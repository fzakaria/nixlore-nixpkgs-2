From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation-time checking of systemd units
Date: Tue, 04 Jan 2022 09:44:26 +0000
Message-ID: <153369.c1004660142@nixpkgs.nixlore.dev>
In-Reply-To: <153369@nixpkgs.nixlore.dev>
References: <153369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153369#issuecomment-1004660142
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will only work for units configured via `config.systemd.services`, so won't work for units coming via `config.systemd.packages`, or other units provided by systemd itself.

This means, it can only be used for some units, which might be very confusing.

A "linter" phase while assembling the system closure might work better, and also cover these use cases, without requiring any changes to the module system. What do you think?
