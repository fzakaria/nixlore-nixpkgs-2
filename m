From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add alternative option to set credentials
Date: Fri, 21 Jul 2023 07:08:26 +0000
Message-ID: <244477.c1645085471@nixpkgs.nixlore.dev>
In-Reply-To: <244477@nixpkgs.nixlore.dev>
References: <244477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244477#issuecomment-1645085471
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need an alternative? Is there something the other variant does not support?

To pass environment variables suffixed by `_FILE` without special permission on the corresponding file (by leveraging systemd credentials, the file can be owned by `root:root`).

Better security overall as a systemd unit for a given cert cannot access secrets for systemd units for other certs.

> Can we unify them? Having options makes the code more complex and harder to test

Yes, we can remove `credentialFile` as it does less than `credentials`. Perhaps by soft deprecating `credentialFile`
