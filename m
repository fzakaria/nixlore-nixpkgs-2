From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: use QMP API to watch for VM state
Date: Fri, 29 Sep 2023 19:54:32 +0000
Message-ID: <257535.rc1341745079@nixpkgs.nixlore.dev>
In-Reply-To: <257535.patch.f94876a65cb5@nixpkgs.nixlore.dev>
References: <257535@nixpkgs.nixlore.dev> <257535.patch.f94876a65cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257535#discussion_r1341745079
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/qmp.py b/nixos/lib/test-driver/test_driver/qmp.py
> @@ -0,0 +1,65 @@
> [...]
> +
> +    def _readmsg(self) -> Dict[str, Any]:
> +        line = self.reader.readline()
> +        return json.loads(line)
> +
> +    def _raise_unexpected_msg(self, msg: Dict[str, Any]) -> None:
> +        m = json.dumps(msg, sort_keys=True, indent=4)
> +        raise RuntimeError(f"Got unexpected qmp response: {m}")

I don't like that this class serializes useful information into a string and then throws it as a generic runtime error.

Can this PR please create a completely new throwable error class that:

- inherits from runtime error
- provides a nice [`__str__`](https://docs.python.org/3/reference/datamodel.html#object.__str__) method for everyone who just wants to print it
- but also provides access to the actual object as an object

This way users can decide themselves if they want to just print stuff or actually look into the error programmatically, instead of this chance be taken away due to premature serialization.
