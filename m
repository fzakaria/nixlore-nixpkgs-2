From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/privoxy: add https and settings options
Date: Thu, 11 Mar 2021 01:01:19 +0000
Message-ID: <115005.c796339164@nixpkgs.nixlore.dev>
In-Reply-To: <115005@nixpkgs.nixlore.dev>
References: <115005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115005#issuecomment-796339164
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon closer inspection, while the order does matter, in my case I should be able to put the `forward-socks5t` rule at the end, which leads to this configuration:

```

  services.privoxy = {
    enable = true;
    settings = {
      toggle = true;
      forward = [ " /                    ."
                  "192.168.*.*/          ."
                  "10.*.*.*/             ."
                  "127.*.*.*/            ."
                  "localhost/            ."
                ];
      forward-socks5t = ".onion/              127.0.0.1:9050 .";
    };   
  };
```

However, it fails to build with the error:

```
error: undefined variable 'certificate-directory' at /home/emmanuel/projects/nixpkgs/nixos/modules/services/networking/privoxy.nix:195:12
```

It's unclear what `settings.certificate-directory` should be set to, given I'm not using that feature.
