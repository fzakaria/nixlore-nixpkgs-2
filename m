From: "skeet70" <skeet70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode.fhs: won't start first time
Date: Wed, 13 Sep 2023 21:18:41 +0000
Message-ID: <246509.c1718330705@nixpkgs.nixlore.dev>
In-Reply-To: <246509@nixpkgs.nixlore.dev>
References: <246509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246509#issuecomment-1718330705
X-GitHub-Login: skeet70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also on unstable, using home manager and wayland (config [here](https://github.com/skeet70/nixos-config/blob/main/modules/home-manager/vscode.nix)). Not using `vscode.fhs`. I hadn't done a system upgrade for a while, upgraded and now have this issue. 

```
[main 2023-09-13T21:13:57.709Z] resolveShellEnv(): skipped (VSCODE_CLI is set)
[0913/151357.732454:ERROR:process_memory_range.cc(75)] read out of range
[0913/151357.738728:ERROR:directory_reader_posix.cc(42)] opendir /home/mumu/.config/Code/Crashpad/attachments/7f39e281-2a03-4e93-ad4f-367f97e2087e: No such file or directory (2)
[0913/151357.745416:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl.so: cannot open shared object file: No such file or directory
[0913/151357.745449:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl-gnutls.so.4: cannot open shared object file: No such file or directory
[0913/151357.745463:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl-nss.so.4: cannot open shared object file: No such file or directory
[0913/151357.745473:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl.so.4: cannot open shared object file: No such file or directory
```

same behavior starting with `--disable-extensions` or `code --ozone-platform=wayland --enable--features=UseOzonePlatform`.

It does start if I force `Xwayland` with `env -u WAYLAND_DISPLAY code .`.
