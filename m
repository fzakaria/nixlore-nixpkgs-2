From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby: file ordering nondeterminism in gemspec
Date: Sat, 24 Sep 2022 11:00:42 +0000
Message-ID: <192729.c1256940494@nixpkgs.nixlore.dev>
In-Reply-To: <192729@nixpkgs.nixlore.dev>
References: <192729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192729#issuecomment-1256940494
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this list is generated with the standard Ruby `Dir` function, which in 2.x leaves the sorting up to the filesystem, but from 3.x onwards [by default sorts the results](https://docs.ruby-lang.org/en/3.0/Dir.html) itself. So perhaps we should just update to Ruby 3.x.

In general 2.7 is in [security maintenance](https://www.ruby-lang.org/en/news/2022/04/12/ruby-2-7-6-released/) mode, so it will only receive security updates and we should probably plan to move things to 3.x
