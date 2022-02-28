From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 28 Feb 2022 09:32:05 +0000
Message-ID: <162063.c1054061250@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1054061250
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then need to remove this option from the list of deprecated.

No, `services.logrotate.extraConfig` is deprecated in favor of `services.logrotate.settings` as said in the option description. Both achieve the same result.

> `"file1" "file2" {` vs `"file1"\n"file2"\n{`

I find new lines ambiguous, in particular I don't understand how logrotate makes the difference between a file named "dateext" and the option "dateext" in the following config:
```
dateext
file1
{
daily
rotate 1
}
```
(after testing it turns out logrotate handles "file1" as a filenames if it starts with a / or is quoted, the above snippet generates an error)

In practice the generated config will have a new line between global options and quotes, so there will also be a visual clue, but I don't particularly find either more readable than the other.
On a busy debian system, for single files I have 16 inline (`/file {`) and 2 separated by a newline (`/file\n{`), for multiple files I have two of each so there is no clear cut really... I guess that I can agree that a very long list is painful to read, and since I don't care I probably ought to change it... and it then wouldn't make sense to try to keep single items on the same line, so, ok, sold; I'll update this as well later with the rest.
