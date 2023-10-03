From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/bit-representation: init
Date: Tue, 03 Oct 2023 20:21:20 +0000
Message-ID: <258834.rc1344692513@nixpkgs.nixlore.dev>
In-Reply-To: <258834@nixpkgs.nixlore.dev>
References: <258834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258834#discussion_r1344692513
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/bit-representation.nix b/lib/bit-representation.nix
> @@ -0,0 +1,106 @@
> [...]
> +      a = 10;
> +      b = 11;
> +      c = 12;
> +      d = 13;
> +      e = 14;
> +      f = 15;
> +    };
> +  };

Since this is a read-only constant mapping, why not unroll it instead of using an otherwise useless `rec` plus `//`?

```suggestion
  bitMappings = { # maps characters to values
    binary = {
      "0" = 0;
      "1" = 1;
    };
    octal = {
      "0" = 0;
      "1" = 1;
      "2" = 2;
      "3" = 3;
      "4" = 4;
      "5" = 5;
      "6" = 6;
      "7" = 7;
    };
    decimal = {
      "0" = 0;
      "1" = 1;
      "2" = 2;
      "3" = 3;
      "4" = 4;
      "5" = 5;
      "6" = 6;
      "7" = 7;
      "8" = 8;
      "9" = 9;
    };
    hexadecimal = {
      "0" = 0;
      "1" = 1;
      "2" = 2;
      "3" = 3;
      "4" = 4;
      "5" = 5;
      "6" = 6;
      "7" = 7;
      "8" = 8;
      "9" = 9;
      a = 10;
      b = 11;
      c = 12;
      d = 13;
      e = 14;
      f = 15;
    };
  };
```

Also, what about using uppercase letters to the hexadecimal extras?
