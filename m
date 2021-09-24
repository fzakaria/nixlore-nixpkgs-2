From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Fri, 24 Sep 2021 08:24:54 +0000
Message-ID: <134618.c926443300@nixpkgs.nixlore.dev>
In-Reply-To: <134618@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#issuecomment-926443300
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does wpa_supplicant allow several config files?

No, I don't think it does. It does support multiple configuration files, but one file per network interface only.

> e.g. if someone has an @ in the password or so.

I have been very careful with that: the expansion happens if and only if the file contains `@VARIABLE@` where VARIABLE is an existing environment  variable. So, a single `@`  won't cause and expansion, similarly `myp@ssw@rd` won't be expanded, unless the user defined a `ssw` variable.
