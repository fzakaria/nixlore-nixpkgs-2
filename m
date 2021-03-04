From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Remove google_default_client_{id,secret}
Date: Thu, 04 Mar 2021 10:46:56 +0000
Message-ID: <114977.c790520661@nixpkgs.nixlore.dev>
In-Reply-To: <114977@nixpkgs.nixlore.dev>
References: <114977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114977#issuecomment-790520661
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer yeah, good question, I also wanted to investigate this more and was hoping that it would be a backported upstream patch but unfortunately it doesn't look like that's the case. I thought it was a fix because `switches::kOAuth2Client{ID,Secret}` are already defined but apparently they are only intended to override `GOOGLE_CLIENT_ID_MAIN` and `GOOGLE_CLIENT_SECRET_MAIN` while this patch also uses the switches for `GOOGLE_DEFAULT_CLIENT_ID` and `GOOGLE_DEFAULT_CLIENT_SECRET`.

From https://source.chromium.org/chromium/chromium/src/+/refs/tags/89.0.4389.72:google_apis/google_api_keys.h:
```
// The keys must either be provided using preprocessor variables (set via e.g.
// GN args). Alternatively, they can be overridden at runtime using one of the
// following methods (in priority order):
// - Command line parameters (only for GOOGLE_CLIENT_ID_MAIN and
//   GOOGLE_CLIENT_SECRET_MAIN values). The command-line parameters are
//   --oauth2-client-id and --oauth2-client-secret.
// - Config file entry of the same name. Path to a config file is set via the
//   --gaia-config command line parameter. See google_apis/gaia/gaia_config.h
//   for syntax reference.
// - Environment variables of the same name. Environment variable overrides will
//   be ignored for official Google Chrome builds.
//
// The names of the preprocessor variables (or environment variables
// to override them at runtime in Chromium builds) are as follows:
// - GOOGLE_API_KEY: The API key, a.k.a. developer key.
// - GOOGLE_DEFAULT_CLIENT_ID: If set, this is used as the default for
//   all client IDs not otherwise set.  This is intended only for
//   development.
// - GOOGLE_DEFAULT_CLIENT_SECRET: If set, this is used as the default
//   for all client secrets.  This is intended only for development.
// - GOOGLE_CLIENT_ID_[client name]
//   (e.g. GOOGLE_CLIENT_ID_CLOUD_PRINT, i.e. one for each item in the
//   OAuth2Client enumeration below)
// - GOOGLE_CLIENT_SECRET_[client name]
//   (e.g. GOOGLE_CLIENT_SECRET_CLOUD_PRINT, i.e. one for each item in
//   the OAuth2Client enumeration below)
```

Though https://source.chromium.org/chromium/chromium/src/+/refs/tags/89.0.4389.72:google_apis/google_api_keys.cc states something slightly different (there it seems like the CLI arguments apply for `GOOGLE_DEFAULT_CLIENT_*` as well):
```
    // We currently only allow overriding the baked-in values for the
    // default OAuth2 client ID and secret using a command-line
    // argument and gaia config, since that is useful to enable testing against
    // staging servers, and since that was what was possible and
    // likely practiced by the QA team before this implementation was
    // written.
```

So after investigating this a bit more it seems like it would actually be best not to apply this patch, at least not for now. Only very few users might need it, `--gaia-config` should work (and maybe even the environment variables - we use the official build settings but it's not Chrome), and such patches can be annoying to maintain. So I'd suggest we wait until someone complains / needs that feature, try the other alternatives first, and if all else fails we can still decide to apply the patch if we want.
