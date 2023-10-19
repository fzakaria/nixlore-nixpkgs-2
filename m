From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: use QMP API to watch for VM state
Date: Thu, 19 Oct 2023 14:40:40 +0000
Message-ID: <257535.rc1365663370@nixpkgs.nixlore.dev>
In-Reply-To: <257535.rc1341750103@nixpkgs.nixlore.dev>
References: <257535@nixpkgs.nixlore.dev> <257535.rc1341750103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257535#discussion_r1365663370
X-GitHub-Login: RaitoBezarius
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

I went for an assert rather than dropping them, let me know if I implemented enough of your proposal, the shaking is called `read_pending_messages` and is public, the "wait for new result" is `_wait_for_new_result`, I feel it's kinda an impl detail that should not be offered to public consumers.
