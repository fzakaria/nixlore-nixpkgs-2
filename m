From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breitbandmessung: init at 3.1.0
Date: Thu, 27 Jan 2022 13:04:21 +0000
Message-ID: <156855.c1023184622@nixpkgs.nixlore.dev>
In-Reply-To: <156855@nixpkgs.nixlore.dev>
References: <156855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156855#issuecomment-1023184622
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the problem. At first start, it checks whether it runs on a supported operating system, namely Ubuntu/Debian and when successful writes this information to it's config folder.

During testing I added a `fake-lsb-release` script, which emulates Debian.
But I removed the script after checking that the program still starts fine, which it does because of the stored information on my user account.

Now that the script is in place again, the program also starts fine during the test.
