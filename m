From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcfflasher: init at 4.0.3-beta
Date: Tue, 07 Feb 2023 21:06:54 +0000
Message-ID: <215149.rc1099241292@nixpkgs.nixlore.dev>
In-Reply-To: <215149.patch.a5b2cf49b93a@nixpkgs.nixlore.dev>
References: <215149@nixpkgs.nixlore.dev> <215149.patch.a5b2cf49b93a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215149#discussion_r1099241292
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcfflasher/default.nix b/pkgs/applications/misc/gcfflasher/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    mv GCFFlasher $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "CFFlasher is the tool to program the firmware of dresden elektronik's Zigbee products";
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.fleaz ];
> +  };

```suggestion
  meta = with lib; {
    description = "CFFlasher is the tool to program the firmware of dresden elektronik's Zigbee products";
    homepage = "...";
    license = licenses.bsd3;
    maintainers = with maintainers; [ fleaz ];
  };
```

- Adding the homepage makes it easier to navigate to the upstream project and browse changes.
- Using `with maintainers;` makes the maintainers list less noisy and easier to change.
