From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logrotate: cleanup legacy options
Date: Mon, 13 Jun 2022 03:03:57 +0000
Message-ID: <164169.c1153410528@nixpkgs.nixlore.dev>
In-Reply-To: <164169@nixpkgs.nixlore.dev>
References: <164169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164169#issuecomment-1153410528
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Awesome! I think we should include an example for settings now, though.

Good point, i've added one:
```
        example = literalExpression ''
          {
            # global options
            header = {
              dateext = true;
            };
            # example custom files
            "/var/log/mylog.log" = {
              frequency = "daily";
              rotate = 3;
            };
            "multiple paths" = {
               files = [
                "/var/log/first*.log"
                "/var/log/second.log"
              ];
            };
          };
          '';
```
(and tested the example in my config to make sure)


Rebased to address merge conflict in release notes.

Also please note a comment in the original PR made me open #177106 a few days ago, should I just add that commit here and close the other one? (doesn't really matter either way)
