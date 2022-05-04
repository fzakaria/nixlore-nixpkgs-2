From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] headset-charge-indicator: init at 2021-08-15
Date: Wed, 04 May 2022 17:38:08 +0000
Message-ID: <161404.rc865104722@nixpkgs.nixlore.dev>
In-Reply-To: <161404.patch.f02a08d477f2@nixpkgs.nixlore.dev>
References: <161404@nixpkgs.nixlore.dev> <161404.patch.f02a08d477f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161404#discussion_r865104722
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/headset-charge-indicator/default.nix b/pkgs/tools/audio/headset-charge-indicator/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  # The last versioned release is 1.0.0.0 from 2020, since then there were updates but no versioned release.
> +  # This is not marked unstable because upstream encourages installation from source.
> +  pname = "headset-charge-indicator";
> +  version = "2021-08-15";
> +
> +  src = fetchFromGitHub {
> +    owner = "centic9";
> +    repo = "${pname}";

It's better to use the name headset-charge-indicator (rather than substitution by pname) here in case someone decides to override the package name. That prevents surprises if someone decides to override pname.
