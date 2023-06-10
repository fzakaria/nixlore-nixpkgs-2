From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: fprintd settings
Date: Sat, 10 Jun 2023 17:33:35 +0000
Message-ID: <217726.c1585747631@nixpkgs.nixlore.dev>
In-Reply-To: <217726@nixpkgs.nixlore.dev>
References: <217726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217726#issuecomment-1585747631
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you planning to catch up with the feedback otherwise I might fork your PR and adjust regarding feedback?

I am, but I've been busy and sick recently, so can't tell you when I'll get to it. Feel free to fork/work on it if you have the time.

I haven't had a chance to address the type comments yet, so beware:

The ranges are a bit awkward because both `timeout` and `max_tries` have a special case where a negative value (`-1` for example) disables the option. This should maybe be represented with a `nullOr` or `enum [ "none" (-1) ]` or something if a type range is used to limit `timeout>=10` and `max_tries>=1` otherwise.
