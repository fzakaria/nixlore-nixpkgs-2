From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Wed, 23 Nov 2022 07:15:46 +0000
Message-ID: <201951.c1324640560@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1324640560
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue Nov 22, 2022 at 11:37 PM CET, Mathnerd314 wrote:
> I would call it `noto-fonts-latin` though to make clear that it only works for English-speaking users and a few other lucky alphabets.

I think `noto-fonts-latin` is confusing *since* it also contains
cyrillic and greek alphabet. what do you think about `noto-fonts-basic`
like FreeBSD, or `noto-fonts-minimal`?

> The other possibility I'll mention for posterity is to installing all the fonts as before, but to use fontconfig magic to merge all the fonts into one font entry. Fedora does this with a [complex Lua script](https://src.fedoraproject.org/rpms/google-noto-fonts/blob/rawhide/f/google-noto-fonts.spec#_47). I think it works pretty well for the common case of specifying "Noto Sans" and having all symbols available, but I'm not sure it uses the correct font if a document specifies a specific font like "Noto Sans Sinhala". I don't know if this fits your requirements since it doesn't save any disk space.

I haven't looked into the script yet, but I think spliting the fonts up
in one font for each script is an upstream decision we should respect
(even though I personally also would have put everything into one font,
since supporting all scripts with uniformity is kind of the mission of
Noto).

However, what I can tell from my last days of digging arround in font
packages and their git logs, that apearently, font programs
(particulary, libfontconfig) can't handle fonts with a large number of
symbols (Source: 95bbf889f7e27ea303180416fec779ded960f537). I don't know
if Noto already has enough symbols to run into this problems, but since
they aim to support pretty much every script in unicode, I can imagine it.

>Still another option is to write [a fontconfig to exclude all but the latin fonts](https://unix.stackexchange.com/questions/534284/reject-all-fonts-from-a-directory-except-one-with-fontconfig) and then load this for applications that don't have good font menus. But last I tried all the applications I use can handle the 200-ish fonts in Noto just fine. Which programs in particula r are problematic?

A friend of mine has reported problems with Inkscape. Maybe „almost
unusable“ is a bit of an overexageration, but it is at least annoying if
you have a font starting with l selected, want to select one starting
with p, and have to scroll through 150 fonts you'll never need in your
life.
