From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] relpipe: init at 0.17.1
Date: Tue, 10 Aug 2021 06:00:37 +0000
Message-ID: <89787.rc685713545@nixpkgs.nixlore.dev>
In-Reply-To: <89787.patch.bbb1f4ac2f34@nixpkgs.nixlore.dev>
References: <89787@nixpkgs.nixlore.dev> <89787.patch.bbb1f4ac2f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89787#discussion_r685713545
X-GitHub-Login: doronbehar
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

It would be nice if it was possible to disable some of these packages, to spare some closure size for those who wish so.
