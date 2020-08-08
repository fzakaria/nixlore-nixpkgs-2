From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mblaze: fix mcom to use file utility.
Date: Sat, 08 Aug 2020 16:25:44 +0000
Message-ID: <94881.rc467480784@nixpkgs.nixlore.dev>
In-Reply-To: <94881.patch.1e777e5ef02c@nixpkgs.nixlore.dev>
References: <94881@nixpkgs.nixlore.dev> <94881.patch.1e777e5ef02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94881#discussion_r467480784
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mblaze/default.nix b/pkgs/applications/networking/mailreaders/mblaze/default.nix
> @@ -26,6 +28,7 @@ stdenv.mkDerivation rec {
>      install -Dm644 -t $out/share/zsh/site-functions contrib/_mblaze
>    '' + lib.optionalString (ruby != null) ''
>      install -Dt $out/bin contrib/msuck contrib/mblow
> +    wrapProgram $out/bin/mcom --prefix PATH : ${lib.makeBinPath [ file ]}

For purity, we should also wrap it with other stuff, like awk, even if it’s likely to be in PATH. Maybe have a look at the source code and see what it needs?

You should be able to test with

```sh
EDITOR=$(command -v nano) PATH= $(command -v mcom)
```
