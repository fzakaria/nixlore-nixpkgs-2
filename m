From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tweetxvault: init at 0.2.5
Date: Wed, 08 Jul 2026 00:35:04 +0000
Message-ID: <539135.rc3540492603@nixpkgs.nixlore.dev>
In-Reply-To: <539135.patch.5cc364d3b42a@nixpkgs.nixlore.dev>
References: <539135@nixpkgs.nixlore.dev> <539135.patch.5cc364d3b42a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539135#discussion_r3540492603
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260708003504.GDVXiuwRawnRmjioj7-_z9Z2oWkRFhvs5UcrGIDYTJQ@z>

> diff --git a/pkgs/by-name/tw/tweetxvault/package.nix b/pkgs/by-name/tw/tweetxvault/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  optional-dependencies = with python3Packages; {
> +    embed = [
> +      huggingface-hub
> +      onnxruntime
> +      tokenizers
> +    ];
> +  };

```suggestion
  optional-dependencies = {
    embed = with python3Packages; [
      huggingface-hub
      onnxruntime
      tokenizers
    ];
  };
```

I think this is better for readability.
