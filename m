From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add a read-only option for the FQDN
Date: Sun, 11 Oct 2020 11:12:36 +0000
Message-ID: <100155.c706688474@nixpkgs.nixlore.dev>
In-Reply-To: <100155@nixpkgs.nixlore.dev>
References: <100155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100155#issuecomment-706688474
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> although this is convenient, I'm not sure this is great behavior. Mainly from it being nullable.

Yeah, that was also my main concern. It's clearly not ideal as we don't have any nice null safety like e.g. Kotlin. So AFAIK any of the following can happen:
- The user checks for `null` (would be the most safe but this isn't enforced and requires more code when using it)
- The user gets the `cannot coerce null value to string` error and analyzing the trace might be a PITA
- It's used as value or default value for another option that might be of the same type. This is probably the most dangerous case as the FQDN could be omitted without an error (though at least if the FQDN is really required the option shouldn't be nullable).

It's also important to note that `networking.fqdn` will be `null` with the default configuration due to `networking.domain`.

> If you really needed an FQDN to be defined, wouldn't you rather want an error thrown at evalModules time?

I guess this depends on the usage. E.g. some modules might optionally take an FQDN and either skip the configuration directive or provide a default value in case of `null` (but again this could also result in unexpected consequences). Personally I'm not really sure what's better.
