From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-iam-authenticator: 0.5.2 -> 0.5.3
Date: Wed, 09 Jun 2021 11:16:48 +0000
Message-ID: <126335.c857609278@nixpkgs.nixlore.dev>
In-Reply-To: <126335@nixpkgs.nixlore.dev>
References: <126335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126335#issuecomment-857609278
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the easiest solution right now is to force go mod to revendor:
```
# Upstream has inconsistent vendoring, see <issue link>
deleteVendor = true;
vendorSha256 = "0000000000000000000000000000000000000000000000000000";
```
Then adjust vendorSha256 according to the build error.
