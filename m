From: "jdheyburn" <jdheyburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: Create superuser idempotently
Date: Mon, 21 Nov 2022 21:04:45 +0000
Message-ID: <188843.c1322639038@nixpkgs.nixlore.dev>
In-Reply-To: <188843@nixpkgs.nixlore.dev>
References: <188843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188843#issuecomment-1322639038
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for the review!

I wasn't aware of `healthchecks-manage createsuperuser` but it looks like that does what I want already.

Since this would need `DJANGO_SUPERUSER_PASSWORD` to be set as an env var, it would make sense that this project is refactored to use an EnvironmentFile that the user provides, otherwise the secret would be in plaintext. Do other Django apps handle this problem like this?

I can have a stab at that in a separate PR, if that's something @phaer agrees with. Although it would be a breaking change.
