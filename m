From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/gnupg: init
Date: Thu, 09 Mar 2023 09:34:02 +0000
Message-ID: <214910.rc1130718097@nixpkgs.nixlore.dev>
In-Reply-To: <214910.rc1130025604@nixpkgs.nixlore.dev>
References: <214910@nixpkgs.nixlore.dev> <214910.rc1130025604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214910#discussion_r1130718097
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -406,25 +406,23 @@ def nested(self, msg: str, attrs: Dict[str, str] = {}) -> _GeneratorContextManag
> [...]
> -            return answer
> +        assert self.monitor is not None
> +        answer = ""
> +        while True:
> +            undecoded_answer = self.monitor.recv(1024)
> +            if not undecoded_answer:
> +                break
> +            answer += undecoded_answer.decode()

Note that all I've done in this commit is removing the `with self.nested` to decrease the log verbosity.
I think you need to git bisect/blame further.
