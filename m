From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No support for `MapAddress` in `tor`
Date: Mon, 05 Jun 2023 23:22:20 +0000
Message-ID: <235460.c1577675596@nixpkgs.nixlore.dev>
In-Reply-To: <235460@nixpkgs.nixlore.dev>
References: <235460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235460#issuecomment-1577675596
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While a dedicated nixos option might be nice, you do not need one to accomplish your goals here.

The services.tor.settings set follows [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) so you are able to specify the `MapAddress` option like so:

```
  services.tor = {
    enable = true;
    settings = {
      MapAddress = [
        "Test.com 2.2.2.2"
      ];
    };
  };
```

You can then check the generated torrc and should see something like this:

```
MapAddress Test.com 2.2.2.2
```

An option would be nicer and can add some type checking, but not having one shouldn't be a blocking obstacle on this.
