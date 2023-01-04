From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Wed, 04 Jan 2023 12:53:05 +0000
Message-ID: <201907.c1370894777@nixpkgs.nixlore.dev>
In-Reply-To: <201907@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#issuecomment-1370894777
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The biggest problem with this PR is that it breaks backwards compatibility without providing a clear migration path. I am not entirely sure how this should be done for this module. Ideally, old configurations should still work but raise warnings with instructions on how to migrate.

So I think there are two options for this, either parse the old config and transform it into an attrset, or append it directly at the end of the configuration file, note that this would only apply to the jails config. Both options are hackish imo, thus I don't know which one is best...
