From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: init
Date: Tue, 08 Mar 2022 20:17:26 +0000
Message-ID: <162535.rc822036347@nixpkgs.nixlore.dev>
In-Reply-To: <162535.patch.70c1e849c0b5@nixpkgs.nixlore.dev>
References: <162535@nixpkgs.nixlore.dev> <162535.patch.70c1e849c0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162535#discussion_r822036347
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pacemaker.nix b/nixos/tests/pacemaker.nix
> @@ -0,0 +1,110 @@
> [...]
> +        if match:
> +          for machine in machines:
> +            if machine.name == match.group(1):
> +              current_node = machine
> +          break
> +        time.sleep(1)
> +
> +      print(f"Service running on {current_node}")

```suggestion
      current_node.log("Service running here!")
```

I can't find the printed message in the output. It should probably be logged like this instead
