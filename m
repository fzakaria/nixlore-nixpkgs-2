From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment.nix: Split "less -R" into PAGER and LESS
Date: Mon, 03 May 2021 14:39:48 +0000
Message-ID: <110960.c831303879@nixpkgs.nixlore.dev>
In-Reply-To: <110960@nixpkgs.nixlore.dev>
References: <110960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110960#issuecomment-831303879
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about the constellation of possible settings:

|              | PAGER unset | PAGER set |
| -------- | --------------- | ----------- |
| **LESS unset** | No change    | Tools which directly invoke `less` will now pick up -R |
| **LESS set** | Things using PAGER will no longer pass -R, if they want the behaviour they'll have to add it to LESS themselves | No change |

In any case, I think this is probably low impact beyond mild annoyance.
