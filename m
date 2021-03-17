From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME does not react helpfully upon failure
Date: Wed, 17 Mar 2021 20:51:19 +0000
Message-ID: <116652.c801434500@nixpkgs.nixlore.dev>
In-Reply-To: <116652@nixpkgs.nixlore.dev>
References: <116652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116652#issuecomment-801434500
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I believe it would have been better if the failure of this service would have either:
> automatically triggered a complete lego run
> given the user some clearer error message on how to manually trigger a complete run, for example with a separate systemd service executing the run script, that can be called manually.

There's a documented process [in the NixOS Manual](https://nixos.org/manual/nixos/stable/index.html#module-security-acme-regenerate) for triggering a manual renewal of certificates which would also resolve your issue. This avoids the need for a second service for a full renewal.

With regards to performing a full renewal automatically when incremental renewal fails; This is very difficult given how much complexity there already is in the service's scripting. Without reading the output of lego itself we can't be sure what the cause of the error is, of which there are many.

Failing the entire systemd service is the most helpful thing we can do. You will see a failed service when you do a `nixos-rebuild`, and it will clearly log to the journal that there was an error. There's a number of reasons I wouldn't want to put any other echo statements or remediation steps in:
- Recurring failures could trigger rate limits from LetsEncrypt
- Recommending to run `systemctl clean --what=state acme-$domain.service` for all renewal failures would make it more difficult to later debug one-off issues (e.g. #101445).
- Reading the output + maintaining a list of errors -> solutions in code would be very time consuming for @nixos/acme and fixes wouldn't necessarily be reliable.

I appreciate you taking the time to write this ticket but I can't think of a way to action this more effectively. I can update the header in the manual wrt running systemctl clean to recommend it as a more general troubleshooting step.
