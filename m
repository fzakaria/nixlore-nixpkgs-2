From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foomatic-db-engine missing database
Date: Tue, 19 Sep 2023 16:18:40 +0000
Message-ID: <236450.c1726024462@nixpkgs.nixlore.dev>
In-Reply-To: <236450@nixpkgs.nixlore.dev>
References: <236450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236450#issuecomment-1726024462
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how these dependencies could be defined in a consistent but flexible way.  The problem is that `foomatic-db-engine` is just the engine.  There are at least two possible database "combinations" that might be added as database to be used by the package: `foomatic-db` and `foomatic-db + foomatic-db-nonfree`.  The packages `foomaitc-db-ppds{,-withNonfreeDb}` internally do exactly that: They sets up `foomatic-db-engine` with the proper combinations of database packages.  But someone working on the database might want to use a different (not packaged) version of the database. 

Do you have a specific setup of dependencies in mind that we might implement?
