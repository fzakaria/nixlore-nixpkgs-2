From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: {28,29.1-rc1} -> 29.1
Date: Sat, 05 Aug 2023 20:26:11 +0000
Message-ID: <246203.c1666598095@nixpkgs.nixlore.dev>
In-Reply-To: <246203@nixpkgs.nixlore.dev>
References: <246203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246203#issuecomment-1666598095
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe for now we can at least merge the update from `29.1-rc1` to `29.1`. Changing the default version breaks other packages like `notmuch` for me.

**EDIT:** As requested, here are all the test failures in notmuch:
```
T453-emacs-reply: Testing emacs reply
 FAIL   tar not inlined by default
	--- T453-emacs-reply.1.EXPECTED	2023-08-06 10:17:32.866652391 +0000
	+++ T453-emacs-reply.1.OUTPUT	2023-08-06 10:17:32.867652384 +0000
	@@ -1,7 +1,6 @@
	 From: Notmuch Test Suite <test_suite@notmuchmail.org>
	 To: Antoine Beaupré <anarcat@orangeseeds.org>
	 Subject: Re: bug: "no top level messages" crash on Zen email loops
	-In-Reply-To: <874llc2bkp.fsf@curie.anarc.at>
	 Fcc: MAIL_DIR/sent
	 --text follows this line--
	 Antoine Beaupré <anarcat@orangeseeds.org> writes:
nil
 PASS   body, duplicate=1
 PASS   body, duplicate=2
 PASS   duplicate=3, subject
 FAIL   duplicate=4
	--- T453-emacs-reply.5.notmuch-reply-duplicate-4	2023-08-06 10:17:33.247649715 +0000
	+++ T453-emacs-reply.5.OUTPUT	2023-08-06 10:17:33.248649708 +0000
	@@ -1,7 +1,6 @@
	 From: Notmuch Test Suite <test_suite@notmuchmail.org>
	 To: Sean Whitton <spwhitton@spwhitton.name>, 916811@bugs.debian.org, 916805@bugs.debian.org, 916807@bugs.debian.org, 916808@bugs.debian.org, 916809@bugs.debian.org, 916811@bugs.debian.org, 916867@bugs.debian.org, 916869@bugs.debian.org, 916872@bugs.debian.org, 916875@bugs.debian.org, 916876@bugs.debian.org
	 Subject: Re: [Pkg-emacsen-addons] Bug#916811: Increase severity to 'serious'
	-In-Reply-To: <87r2ecrr6x.fsf@zephyr.silentflame.com>
	 Fcc: MAIL_DIR/sent
	 --text follows this line--
	 Sean Whitton <spwhitton@spwhitton.name> writes:
nil

T454-emacs-dont-reply-names: Testing message-dont-reply-to-names in emacs replies
 FAIL   regular expression
	--- T454-emacs-dont-reply-names.1.EXPECTED	2023-08-06 10:17:36.415628846 +0000
	+++ T454-emacs-dont-reply-names.1.OUTPUT	2023-08-06 10:17:36.416628840 +0000
	@@ -1,6 +1,6 @@
	 From: Notmuch Test Suite <test_suite@notmuchmail.org>
	 To: Mikhail Gusarov <dottedmag@dottedmag.net>
	 Subject: Re: [notmuch] Working with Maildir storage?
	-In-Reply-To: <20091117203301.GV3165@dottiness.seas.harvard.edu>
	 Fcc: MAIL_DIR/sent
	 --text follows this line--
	+Lars Kellogg-Stedman <lars@seas.harvard.edu> writes:
nil
 FAIL   predicate
	--- T454-emacs-dont-reply-names.2.EXPECTED-PRED	2023-08-06 10:17:36.464628544 +0000
	+++ T454-emacs-dont-reply-names.2.OUTPUT-PRED	2023-08-06 10:17:36.465628538 +0000
	@@ -2,6 +2,6 @@
	 To: Lars Kellogg-Stedman <lars@seas.harvard.edu>
	 Cc: notmuch@notmuchmail.org
	 Subject: Re: [notmuch] Working with Maildir storage?
	-In-Reply-To: <20091117203301.GV3165@dottiness.seas.harvard.edu>
	 Fcc: MAIL_DIR/sent
	 --text follows this line--
	+Lars Kellogg-Stedman <lars@seas.harvard.edu> writes:
nil
 FAIL   nil value
	--- T454-emacs-dont-reply-names.3.EXPECTED-NIL	2023-08-06 10:17:36.496628347 +0000
	+++ T454-emacs-dont-reply-names.3.OUTPUT-NIL	2023-08-06 10:17:36.497628341 +0000
	@@ -2,6 +2,6 @@
	 To: Lars Kellogg-Stedman <lars@seas.harvard.edu>, Mikhail Gusarov <dottedmag@dottedmag.net>
	 Cc: notmuch@notmuchmail.org
	 Subject: Re: [notmuch] Working with Maildir storage?
	-In-Reply-To: <20091117203301.GV3165@dottiness.seas.harvard.edu>
	 Fcc: MAIL_DIR/sent
	 --text follows this line--
	+Lars Kellogg-Stedman <lars@seas.harvard.edu> writes:
nil

Notmuch test suite complete.
1936/1951 tests passed.
10 broken tests failed as expected.
5 tests failed.
All tests in 2 files skipped.
ERROR: some tests failed; first failed returned error code 1
make: *** [test/Makefile.local:75: test] Error 1
```
All failures are in `T453-emacs-reply: Testing emacs reply`, so it is safe to assume that notmuch testsuite is not emacs 29 compatible in the current version.

This is exactly why I would hope the update to 29.1 is handled separately from changing the default emacs version. One can be done quickly on master, the other one will have to be handle using staging,
