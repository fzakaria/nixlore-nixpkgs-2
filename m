From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 1.49.2 -> 1.50.1
Date: Tue, 18 Jan 2022 16:11:56 +0000
Message-ID: <155064.c1015567133@nixpkgs.nixlore.dev>
In-Reply-To: <155064@nixpkgs.nixlore.dev>
References: <155064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155064#issuecomment-1015567133
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like our default has client before webclient, which according to https://github.com/matrix-org/synapse/issues/11763 will fail
```
        default = [{
          port = 8448;
          bind_address = "";
          type = "http";
          tls = true;
          x_forwarded = false;
          resources = [
            { names = ["client" "webclient"]; compress = true; }
            { names = ["federation"]; compress = false; }
          ];
        }];
```
