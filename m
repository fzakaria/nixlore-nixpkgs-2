From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: munin should not pull in Ruby, Python and Java unconditionally
Date: Sat, 22 Apr 2023 18:12:12 +0000
Message-ID: <227366.c1518720042@nixpkgs.nixlore.dev>
In-Reply-To: <227366@nixpkgs.nixlore.dev>
References: <227366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227366#issuecomment-1518720042
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. As far as I can see,

- Java is required by exactly *one* plugin (for monitoring Tomcat instances).
- Ruby is required by exactly *one* plugin (again: Tomcat... WTF?)
- Python is required by multiple plugins
- Perl is a hard requirement (munin is written in Perl). What needs some scrutinizing, are the required Perl libs. (The [Gentoo ebuild ](https://gitweb.gentoo.org/repo/gentoo.git/tree/net-analyzer/munin/munin-2.0.69-r1.ebuild) contains a comment that the official listing is wrong.)

I'd argue: disabling Java and Ruby by default and mentioning this change in the NixOS changelog should be sufficient.
Perl and Python, I'd leave be. So the usecase of the "just enable it"-user should stil work out of the box. I'd even add some more Perl deps, that are currently missing (e.g. DBD-mysql)

I then can envision two more package variants:

-  `munin-minimal` which also disables Python and some larger Perl Libraries (DBD-mysql, DBD-pg, ...?). As this requires manual intervention, it is also safe to add a "Please ensure you manually add all deps that are required by the plugins you intend to use".
-  `munin-with-java` which re-enables java and ruby
