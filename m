From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: Fix udev rules installation
Date: Sun, 18 Jul 2021 13:41:31 +0000
Message-ID: <130551.rc671844562@nixpkgs.nixlore.dev>
In-Reply-To: <130551.patch.acbc4bd3113a@nixpkgs.nixlore.dev>
References: <130551@nixpkgs.nixlore.dev> <130551.patch.acbc4bd3113a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130551#discussion_r671844562
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
> @@ -116,6 +116,20 @@ mkDerivation rec {
>      "--set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive"
>    ];
>  
> +  cmakeFlags = [

Let's add explanation

```suggestion
  # mixxx installs udev rules to DATADIR instead of SYSCONFDIR
  # let's disable this and install udev rules manually via postInstall
  # see https://github.com/mixxxdj/mixxx/blob/2.3.0/CMakeLists.txt#L1381-L1392
  cmakeFlags = [
```
