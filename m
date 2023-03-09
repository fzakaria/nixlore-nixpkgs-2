From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ruby_3_1: 3.1.2 -> 3.1.3, ruby_3_2: init at 3.2.1
Date: Thu, 09 Mar 2023 08:23:30 +0000
Message-ID: <218114.c1461546196@nixpkgs.nixlore.dev>
In-Reply-To: <218114@nixpkgs.nixlore.dev>
References: <218114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218114#issuecomment-1461546196
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While looking at this I noticed this introduces [Ruby bug #19189](https://bugs.ruby-lang.org/issues/19189) for ruby 3.1 which was fixed in https://github.com/ruby/ruby/pull/6927. I'm using a custom gem config for nokogiri, which fails without this patch. I expected it to be a much more widespread problem, but for reasons I don't understand, most other gems that use pkg-config seem to succeed.


Example gem config:

```nix
  {
    nokogiri = attrs: {
      nativeBuildInputs = [ pkg-config ];
      buildInputs = [
        zlib
        libxml2
        libxslt
      ] ++ lib.optionals stdenv.isDarwin [ libiconv ];
      buildFlags = [
        "--use-system-libraries"
      ];
    };
  }
```

Failure
```
checking for libxml-2.0 using `pkg_config`... no
Please install either the `pkg-config` utility or the `pkg-config` rubygem.
```
