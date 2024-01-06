From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove end-of-life mongodb versions
Date: Sat, 06 Jan 2024 17:55:56 +0000
Message-ID: <195448.c1879768062@nixpkgs.nixlore.dev>
In-Reply-To: <195448@nixpkgs.nixlore.dev>
References: <195448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195448#issuecomment-1879768062
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested Unifi Controller 7 and 8 with different MongoDB versions, and:

For Unifi 7:
* Officially it supports up to MongoDB 4.4
* It works with MongoDB 5, but not 6 or 7.
* The limitation seems to be a very old MongoDB driver
* There's a protocol change in MongoDB 6, so it'll not work with this old driver
* MongoDB 5 doesn't have protocol change from 4, so it still work.

For Unifi 8:
* Officially it still supports only up to MongoDB 4.4
* It works with MongoDB 5, 6 and 7
* They have updated their protocol driver to a 2022 version.
* This driver is compatible with MongoDB 6, 7, 8

This means that it should be possible for us to remove MongoDB 4.4. We probably also want to remove unifiLTS, unifi5, unifi6 as well.

Disclaimer: When I say "it works", it means that I tested basic functionalities, I can't guarantee full compatibility.
