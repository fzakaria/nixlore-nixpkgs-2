From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: use QMP API to watch for VM state
Date: Fri, 29 Sep 2023 20:02:01 +0000
Message-ID: <257535.rc1341750103@nixpkgs.nixlore.dev>
In-Reply-To: <257535.patch.f94876a65cb5@nixpkgs.nixlore.dev>
References: <257535@nixpkgs.nixlore.dev> <257535.patch.f94876a65cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257535#discussion_r1341750103
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/qmp.py b/nixos/lib/test-driver/test_driver/qmp.py
> @@ -0,0 +1,65 @@
> [...]
> +        data: Dict[str, Any] = dict(execute=cmd)
> +        if args != {}:
> +            data["arguments"] = args
> +
> +        json.dump(data, self.writer)
> +        self.writer.write("\n")
> +        self.writer.flush()
> +        return self._result()

Currently, it seems like users would have to care themselves that there are no pending results... is that correct?

this code would look much safer to me if we simply had a results queue and an event queue that both are refilled from a shake_the_tree function. this code could then:

- shake the tree
- check that there is currently no unqueried result (or simply drop them)
- send the message
- shake the tree again (maybe in a loop until there is a result)
- return the result
