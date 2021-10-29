From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: fix escaping, types, allow multiple listeners
Date: Fri, 29 Oct 2021 02:26:08 +0000
Message-ID: <121888.c954358717@nixpkgs.nixlore.dev>
In-Reply-To: <121888@nixpkgs.nixlore.dev>
References: <121888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121888#issuecomment-954358717
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`allow_anonymous` indiscrimately allows anonymous access to the broker, regardless of whether a password file is set or not. on top of that `omitPasswordAuth` only allows users to log in with arbitrary user names (which was the old default), so if the user in your old config was there purely to specify the ACL you don't need `omitPasswordAuth`. :)
