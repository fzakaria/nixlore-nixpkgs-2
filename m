From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lemmy: Support secret options"
Date: Mon, 03 Jul 2023 11:04:02 +0000
Message-ID: <241200.c1617949398@nixpkgs.nixlore.dev>
In-Reply-To: <241200@nixpkgs.nixlore.dev>
References: <241200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241200#issuecomment-1617949398
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand your concerns, I took inspiration from [`services.nextcloud.secretFile`](https://search.nixos.org/options?channel=23.05&show=services.nextcloud.secretFile&from=0&size=50&sort=relevance&type=packages&query=secretFile) which does something similar.
For lemmy it should be possible to limit the secret configuration to the following secrets:

 - `database.uri` (maybe just `database.password`?)
 - `pictrs.api_key`
 - `email.smtp_password`
 - `setup.admin_password`
 
Would it be ok if each secret gets its own option?
I would be willing to work on a new PR.
