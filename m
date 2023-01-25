From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chrome-remote-desktop: init at unstable-2022-02-03
Date: Wed, 25 Jan 2023 22:54:13 +0000
Message-ID: <157962.rc1087266205@nixpkgs.nixlore.dev>
In-Reply-To: <157962.patch.97198da17c3a@nixpkgs.nixlore.dev>
References: <157962@nixpkgs.nixlore.dev> <157962.patch.97198da17c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157962#discussion_r1087266205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix b/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    -e '/^.*sudo_command =/ s/"gksudo .*"/"pkexec"/' \
> +    -e '/^.*command =/ s/s -- sh -c/s sh -c/' \
> +    -i $out/opt/google/chrome-remote-desktop/chrome-remote-desktop
> +    substituteInPlace $out/etc/opt/chrome/native-messaging-hosts/com.google.chrome.remote_desktop.json --replace $replacePrefix/native-messaging-host $out/$replacePrefix/native-messaging-host
> +    substituteInPlace $out/etc/opt/chrome/native-messaging-hosts/com.google.chrome.remote_assistance.json --replace $replacePrefix/remote-assistance-host $out/$replacePrefix/remote-assistance-host
> +
> +    substituteInPlace $out/$replacePrefix/chrome-remote-desktop --replace "USER_SESSION_PATH = " "USER_SESSION_PATH = \"/run/wrappers/bin/crd-user-session\" #"
> +    substituteInPlace $out/$replacePrefix/chrome-remote-desktop --replace /usr/bin/python3 ${python3.withPackages (ps: with ps; [ psutil ])}/bin/python3

substituteInPlace can take multiple replace arguemnts.

```suggestion
    substituteInPlace $out/$replacePrefix/chrome-remote-desktop \
      --replace "USER_SESSION_PATH = " "USER_SESSION_PATH = \"/run/wrappers/bin/crd-user-session\" #" \
      --replace /usr/bin/python3 ${python3.withPackages (ps: with ps; [ psutil ])}/bin/python3
```
and so on
