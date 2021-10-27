From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] couchdb3: 3.1.1 -> 3.2.1
Date: Wed, 27 Oct 2021 22:02:19 +0000
Message-ID: <143034.c953343640@nixpkgs.nixlore.dev>
In-Reply-To: <143034@nixpkgs.nixlore.dev>
References: <143034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143034#issuecomment-953343640
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle  3.1.2 doesn't really address the CVE without adding configuration:

> CouchDB 3.1.2 defaults to the previous behaviour, but adds configuration options to turn Content-Security-Policy headers on for all affected requests.

This configuration is the only breaking difference in 3.2 I noticed though I don't use all features that could have changes.

The other issue is that 3.2 adds support for spidermonkey_78. Which is itself just about to lose support and spidermonkey_68 has not been getting new SPs for a while now. Its rather up to the configuration of a db who can use js and difficult to determine which security bugs referred to by mozilla would actually be relevant to spidermonkey outside the browser.
