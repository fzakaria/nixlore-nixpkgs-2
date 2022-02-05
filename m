From: "kirinnee" <kirinnee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: JetBrains `remote-dev-server`
Date: Sat, 05 Feb 2022 17:03:47 +0000
Message-ID: <153335.c1030660587@nixpkgs.nixlore.dev>
In-Reply-To: <153335@nixpkgs.nixlore.dev>
References: <153335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153335#issuecomment-1030660587
X-GitHub-Login: kirinnee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, if you like me make `/lib64/ld-linux-x86-64.so.2` available through `system.activactionScripts` (I need this for some dependencies of some language anyway), let JetBrains Gateway download a standalone intellij just works.

Following this clue, I figured out what is the problem and managed to get a working prototype. I have a very superficial knowledge of nix: the language, the ecosystem and the stdlib, but here is my [working prototype](https://github.com/kirinnee/test-nix-repo/tree/main/jetbrains).

To refresh, there are 3 important files:
| file | location | usage |
| --- | --- | --- |
| `remote-dev-server.sh` | `$out/$name/bin/remote-dev-server.sh` | CLI interface, for users to use |
| `launcher.sh` | `$out/$name/plugins/remote-dev-server/bin/launcher.sh`  | actual remote dev server stuff, like cloning JBR and setting vmopts for the real IDE |
| `<ide>.sh` |  `$out/bin/${ide}.sh` | the real IDE |

`remote-dev-server.sh` calls `launcher.sh` which calls `<ide>.sh`

The cause is with `launcher.sh` trying to clone JBR to "isolate" the JDK they use by using their own linker:
```
#!/bin/sh
exec /lib64/ld-linux-x86-64.so.2 --library-path "$SELFCONTAINED_LIBS" "${file}.bin" "\$@"
```
This is completely unnecessary as nix bundles everything, including the JDK with JetBrains.

Tested fix:
- Removing lines `226` to `249` (removing the JBR copying)
  ```sh
  SELFCONTAINED_LIBS="$REMOTE_DEV_SERVER_DIR/selfcontained/lib"
  if [ ! -d "$SELFCONTAINED_LIBS" ]; then
    echo "ERROR! Unable to locate libraries for self-contained idea distribution. Directory not found: '$SELFCONTAINED_LIBS'." 
  1>&2
    exit 1
  fi
  
  TEMP_JBR="$IJ_HOST_SYSTEM_DIR/pid.$$.temp.jbr"
  rm -rf "$TEMP_JBR"
  cp -r --symbolic-link "$IDE_HOME/jbr" "$TEMP_JBR"
  
  export "${IDE_PRODUCT_UC}_JDK"="$TEMP_JBR"
  
  patch_bin_file() {
    file="$1"
    mv "$file" "$file.bin"
    cat >"$file" <<EOT
  #!/bin/sh
  exec /lib64/ld-linux-x86-64.so.2 --library-path "$SELFCONTAINED_LIBS" "${file}.bin" "\$@"
  EOT
    chmod 755 "$file"
  }

  find -L "$TEMP_JBR/bin" -type f -executable | while IFS= read -r line; do patch_bin_file "$line"; done
  find -L "$TEMP_JBR/lib" -type f -executable | while IFS= read -r line; do patch_bin_file "$line"; done
  ```
- Removing line `316` (uses the JBR variable for vmopts)
  ```sh
  echo "-Djava.home=$TEMP_JBR" >>"$TEMP_VM_OPTIONS"
  ```
- Pointing the creating a shellWrapper (similar to the one for normal execution) for `remote-dev-server`

The above 3 steps will fix the problem and allow users to have direct access to the remote development script. I am currently using my own implementation and have tested with the following IDEs:
- WebStorm ✅  (need to remove `rm -rf jbr`)
- Idea-U ✅  (need to you non `-no-jbr` download link)
- PhpStorm ✅
- Goland ✅
- RubyMine ✅
- CLion ✅
- PyCharm Pro ✅

I would love to be able to work on this issue, if possible, but as I mentioned earlier, my level of understanding of Nix is very superficial. Please let me know what else can I do advance get this patched in the main branch(es)

Extra note:
Strangely, the JBR is still required as the Jetbrains Gateway Client uses it to locate and determine what UI client it needs. I tried using `-no-jbr` tags or following the original `nixpkgs`'s WebStorm postInstall `rm -rf jbr/`, this prevents the client (Gateway) from connecting even though there isn't any problem starting the remote server itself
