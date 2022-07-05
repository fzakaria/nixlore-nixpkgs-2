From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc locales cause nixos-rebuild to fail
Date: Tue, 05 Jul 2022 12:00:37 +0000
Message-ID: <179486.c1174977448@nixpkgs.nixlore.dev>
In-Reply-To: <179486@nixpkgs.nixlore.dev>
References: <179486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179486#issuecomment-1174977448
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that glibc normalizes locale codeset names according to [this comment extracted from their codebase][glibc-norm]:

```
Normalize codeset name.  There is no standard for the codeset names.
Normalization allows the user to use any of the common names e.g. UTF-8,
utf-8, utf8, UTF8 etc.

We normalize using the following rules:
- Remove all non-alpha-numeric characters
- Lowercase all characters.
- If there are only digits assume it's an ISO standard and prefix with 'iso'
```

Which means that setting `defaultLocale` and `extraLocaleSettings` with `utf8` worked fine before #177318 and #179194.

However, this is not the case with `supportedLocales`, since the name of the locale must match the values in [glibc localedata][glibc-supported] and as such anything other than `UTF-8` variant will break. We should at least give a warning on `defaultLocale` and `extraLocaleConfig` about these changes and the more strict codeset names needed. Since the error that is given to the user right now is not clear on what causes this.

[glibc-norm]: https://sourceware.org/git/?p=glibc.git;a=blob;f=locale/programs/localedef.c;h=35a092a111831c6739f4f1881626c5626395a8fe;hb=HEAD#l561
[glibc-supported]: https://sourceware.org/git/?p=glibc.git;a=blob;f=localedata/SUPPORTED;h=c8b63cc2fe2b4547f2fb1bff6193da68d70bd563;hb=HEAD
