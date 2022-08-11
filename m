From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soundux: init at 0.2.7
Date: Thu, 11 Aug 2022 20:12:27 +0000
Message-ID: <185858.rc943896289@nixpkgs.nixlore.dev>
In-Reply-To: <185858.rc943817070@nixpkgs.nixlore.dev>
References: <185858@nixpkgs.nixlore.dev> <185858.rc943817070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185858#discussion_r943896289
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    makeBinaryWrapper
> +    autoPatchelfHook

I'm assuming you are referring to `makeBinaryWrapper`?  The [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper) states that `makeBinaryWrapper` is usually preferred over `makeWrapper`, and we need the wrapper to set environment variables, unless there is another way to do that.
