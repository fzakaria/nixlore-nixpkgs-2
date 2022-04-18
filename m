From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Firejail module: exposed wrappedBins
Date: Mon, 18 Apr 2022 02:34:53 +0000
Message-ID: <129700.c1101036105@nixpkgs.nixlore.dev>
In-Reply-To: <129700@nixpkgs.nixlore.dev>
References: <129700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129700#issuecomment-1101036105
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I'm closing since, I no longer have the motivation to fix this into a format for the repo. But is the code I'm using to wrap packages

```
{ lib
, firejail
, runtimeShell
}:

{ package
, paths
, args ? ""
, name ? lib.getName package
, profile ? "${firejail}/etc/firejail/${name}.profile"
}:
let
  wrapFileMapper = p: ''wrapProgram "$out/${p}"'';
in
package.overrideAttrs (old: {
  postFixup = /* bash */ ''
    ${old.postFixup or ""}

    # ensure profile exists
    if [[ ! -e ${profile} ]]; then
      echo '"${profile}"' does not exist
      exit 1
    fi

    wrapProgram() {
      local prog="$1"
      local hidden

      hidden="$(dirname "$prog")/.$(basename "$prog")"-wrapped
      while [ -e "$hidden" ]; do
        hidden="''${hidden}_"
      done

      hidden2="''${hidden}_"
      while [ -e "$hidden2" ]; do
        hidden2="''${hidden2}_"
      done

      echo $prog $hidden $hidden2

      # prog - firejail
      # hidden - change name of exec
      # hidden2 - original

      mv "$prog" "$hidden2"

      echo "#!${runtimeShell} -e" > "$hidden"
      echo "exec -a \"$(basename "$prog")\" \"$hidden2\" \"\$@\"" >> "$hidden"
      chmod +x "$hidden"


      echo "#!${runtimeShell} -e" > "$prog"
      echo "exec /run/wrappers/bin/firejail --profile=\"${profile}\" ${args} -- \"$hidden\" \"\$@\"" >> "$prog"
      chmod +x "$prog"

    }

    ${lib.concatMapStringsSep "\n" wrapFileMapper paths}
  '';
})
```

Its kind of dirty since it overrides the original package, but I think I did it that way to be able to easily keep desktop files. Also, for some reason zoom's desktop file has a hardcoded full path, so I just took the easy route.
