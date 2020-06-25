From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Thu, 25 Jun 2020 13:28:09 +0000
Message-ID: <89806.c649541064@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-649541064
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> (.selfservice-wrapped:16314): GLib-CRITICAL **: 16:11:17.634: g_variant_new_string: assertion 'g_utf8_validate (string, -1, NULL)' failed
> ```

sounds like citrix is passing GLib data in some other encoding than the expected UTF-8. Possibly a webkit bug as it seems to originate from `getInjectedBundleInitializationUserData` method. Could you try building webkit with development headers (like we did for GLib https://github.com/NixOS/nixpkgs/pull/72097) to reveal the code/data responsible?

Sorry, cannot debug further at the moment.
