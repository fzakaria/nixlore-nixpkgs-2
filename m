From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: drop insecure default secrets
Date: Fri, 04 Nov 2022 16:53:06 +0000
Message-ID: <198113.c1303872374@nixpkgs.nixlore.dev>
In-Reply-To: <198113@nixpkgs.nixlore.dev>
References: <198113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198113#issuecomment-1303872374
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking about it some more, I think we should be more careful with this.

Throwing an assertion on default admin password being "admin" doesn't make sense. Grafana uses it for [first run](https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#admin_password) and prompts the user to change the password immediately after logging in as admin. Afterwards, the password is stored in the database securely. The settings only really matters for the first run, so it's no biggie if we leave it as default: it's actually better that way, since it's familiar.



Now, the fun part. The `secret_key` part. If I'm reading this right, not only would we have to force users to [generate a AES-256 CBF key](https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#secret_key), we'd also have to force them to [re-encrypt data keys](https://grafana.com/docs/grafana/latest/setup-grafana/configure-security/configure-database-encryption/#re-encrypt-data-keys). And while docs say you CAN change the KEK, I can't find any info on how that should be done. This sounds like "you can change KEK from local to KMS", especially considering that KMS guides instruct you to leave `secret_key` as is to decrypt existing secrets.

Basically, what I'm trying to say is, I am very not confident in "KEK local -> local migration" being a feature that Grafana supports. I haven't found examples, haven't found guides, haven't found commands for that in CLI, haven't found API endpoints .

I am urging somebody with a little more know-how to take a look at this, because the worst-case scenario looks like "I'm right, the PR is merged anyway". That way we'll force our users to go through a migration procedure only to find out that their secrets are now all encrypted, and they can't roll back to the default encryption key because our module doesn't let them do it anymore.
