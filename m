From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox won't let me install add-ons. Now what?
Date: Fri, 11 Dec 2020 11:27:58 +0000
Message-ID: <105987.c743140079@nixpkgs.nixlore.dev>
In-Reply-To: <105987@nixpkgs.nixlore.dev>
References: <105987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105987#issuecomment-743140079
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, the whole process is just plain wrong and #91724 should be reverted.

Extensions are managed in profiles. Each user can have multiple profiles for multiple purposes and those profiles have different add-ons that are required/wanted. Just because the regular user only uses firefox with one profile, does not mean that this is the default for everyone.

So this whole change was breaking, broke working configurations, caused users to use settings on machines that are not managed by nixos. I think this is what a lessons learned should be for and in the future the approvers of a PR for a complex application like firefox should really consider the impact of those changes before pushing them.

If you have an application that has a built in support for handling different profiles and you submit a change that will affect all of the profiles and those profiles even might be synced as well, this is probably a bad idea.
