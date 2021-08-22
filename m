From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] relpipe: init at 0.17.1
Date: Sun, 22 Aug 2021 16:18:07 +0000
Message-ID: <89787.rc693524523@nixpkgs.nixlore.dev>
In-Reply-To: <89787.rc685713545@nixpkgs.nixlore.dev>
References: <89787@nixpkgs.nixlore.dev> <89787.rc685713545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89787#discussion_r693524523
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/relpipe/default.nix b/pkgs/tools/text/relpipe/default.nix
> @@ -0,0 +1,192 @@
> [...]
> +  out-jack = mkRelPipe {
> +    pname = "out-jack";
> +    hash = "16q9ck2qwyy8f7yqcaab1dicwav325cmajqah9q89xrlkjx3mq2j";
> +    deps = [ lib-cli lib-common lib-reader libjack2 ];
> +  };
> +in symlinkJoin {
> +  name = "relpipe";
> +  paths = [

Sure. Or we could split them into an attrset. The upstream intent is that a metapackage will have all of the utilities, but there's nothing wrong with exposing them ala carte.
