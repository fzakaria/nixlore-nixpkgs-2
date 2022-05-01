From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sun, 01 May 2022 14:43:51 +0000
Message-ID: <143134.c1114255699@nixpkgs.nixlore.dev>
In-Reply-To: <143134@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#issuecomment-1114255699
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does recovering the admin account work for you? It errors out for me and I'm not sure what account to login with there.

```
# kanidm account credential reset_credential  --name admin idm_admin
2022-05-01T14:36:05.510597Z ERROR kanidm_cli::common: No valid authentication tokens found. Please login with the 'login' subcommand.

# kanidm login --name anonymous
Login Success for anonymous

# kanidm account credential reset_credential  --name admin idm_admin
2022-05-01T14:43:34.840094Z ERROR kanidm_cli::common: No valid authentication tokens found for admin.
```

I think it's a basic task that we should include in the test. https://kanidm.github.io/kanidm/stable/accounts_and_groups.html#recovering-the-initial-idm_admin-account
