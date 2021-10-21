From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNURadio gr_modtool is broken
Date: Thu, 21 Oct 2021 18:46:52 +0000
Message-ID: <142428.c948905178@nixpkgs.nixlore.dev>
In-Reply-To: <142428@nixpkgs.nixlore.dev>
References: <142428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142428#issuecomment-948905178
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report.

Regarding `setuptools`, that'll be fixed in an upcoming PR. In the meantime you can use the `extraPythonPackages` argument in an overlay decoratively like this:

```nix
self: super: {
  gnuradio = super.gnuradio.override {
    extraPythonPackages = super.lib.attrVals [
      "setuptools"
      # Add more python packages here if you need any.
    ] super.gnuradio.unwrapped.python.pkgs;
  };
}
```

Regarding the permissions issue, I'd consider this an upstream issue no one in NixOS noticed yet. I suggested a fix for it in https://github.com/gnuradio/gnuradio/pull/5227 but it is being discussed at the moment.
