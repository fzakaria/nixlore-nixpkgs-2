From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add alternative option to set credentials
Date: Fri, 21 Jul 2023 08:45:11 +0000
Message-ID: <244477.c1645229695@nixpkgs.nixlore.dev>
In-Reply-To: <244477@nixpkgs.nixlore.dev>
References: <244477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244477#issuecomment-1645229695
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case, there would be no difference between the existing facility (`environmentFile`) and you proposal. The source for `environmentFile` can already (and should) be owned as root with limited permissions. As such it still achieves the same thing. You can also add as many variables as you like to the file. Is there another difference I am overlooking?

 There is a difference. 

I meant that a file containing a secret (not the file referred by `credentialsFile` itself but any file referred by an environment variable suffixed by _FILE within the file referred by `credentialsFile`) can now be owned by `root:root` (chmod 0600) and does not need `root:acme` (chmod 0640). By using systemd credentials, we expose a specific secret only to the 1 systemd unit that needs it, not the whole `acme` group. That is the difference!
