From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TensorFlow ecosystem: `tensorflow` should never be in `propagatedBuildInputs`
Date: Tue, 01 Feb 2022 07:40:26 +0000
Message-ID: <157611.r868753812@nixpkgs.nixlore.dev>
In-Reply-To: <157611@nixpkgs.nixlore.dev>
References: <157611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157611#pullrequestreview-868753812
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We need to be careful now. I understand why you're doing this, but in the end this goes for every package out there. We can't put all of them in `buildInputs` instead because that will break all runtime dependencies.

My understanding from your jaxlib library was that it was different there, but if it's the same here, then those changes should be reverted.

Essentially, what you're asking for is that packages don't retain runtime dependencies in the store paths, but that when you compose them with say `withPackages` you can still get them, but the versions you want. That would be ideal but we're not there.
