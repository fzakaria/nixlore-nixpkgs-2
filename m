From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maid: init at 0.10
Date: Tue, 28 Nov 2023 15:57:49 +0000
Message-ID: <254337.rc1408005339@nixpkgs.nixlore.dev>
In-Reply-To: <254337.r1753257495@nixpkgs.nixlore.dev>
References: <254337@nixpkgs.nixlore.dev> <254337.r1753257495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254337#discussion_r1408005339
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maid/test.nix b/pkgs/by-name/ma/maid/test.nix
> @@ -0,0 +1,29 @@
> [...]
> +    cat > rules.rb <<EOF
> +      Maid.rules do
> +        rule 'ISO' do
> +          trash(dir('test/*.iso'))
> +        end
> +      end
> +    EOF
> +    ${maid}/bin/maid clean --rules rules.rb --force

```suggestion
    maid clean --rules rules.rb --force
```

Same here. Injecting through `nativeBuildInputs` also make the commands more readable.
