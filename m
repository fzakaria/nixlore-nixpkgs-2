From: "CRTified" <carl.schneider+github@ruhr-uni-bochum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mautrix-telegram: add documentation for setting arbitrary secrets
Date: Tue, 10 Nov 2020 21:35:35 +0000
Message-ID: <103347.patch.6718c82d36dd@nixpkgs.nixlore.dev>
In-Reply-To: <103347@nixpkgs.nixlore.dev>
References: <103347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103347/commits/6718c82d36dd68091781c9bd2c28f179e28d4745
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change that allows setting the secrets by an environment file had
the undocumented side effect of allowing to set any key by the environment
file (Related PR: https://github.com/tulir/mautrix-telegram/pull/332).

This is required to e.g. set `bridge.login_shared_secret`, which was not
documented before.
---
 nixos/modules/services/misc/mautrix-telegram.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
index c5e8a5b85ec2..d6482f67b821 100644
--- a/nixos/modules/services/misc/mautrix-telegram.nix
+++ b/nixos/modules/services/misc/mautrix-telegram.nix
@@ -93,12 +93,19 @@ in {
         default = null;
         description = ''
           File containing environment variables to be passed to the mautrix-telegram service,
-          in which secret tokens can be specified securely by defining values for
+          in which secret tokens can be specified securely by defining values for e.g.
           <literal>MAUTRIX_TELEGRAM_APPSERVICE_AS_TOKEN</literal>,
           <literal>MAUTRIX_TELEGRAM_APPSERVICE_HS_TOKEN</literal>,
           <literal>MAUTRIX_TELEGRAM_TELEGRAM_API_ID</literal>,
           <literal>MAUTRIX_TELEGRAM_TELEGRAM_API_HASH</literal> and optionally
           <literal>MAUTRIX_TELEGRAM_TELEGRAM_BOT_TOKEN</literal>.
+          </para>
+
+          <para>
+          These environment variables can also be used to set other options by
+          replacing hierachy levels by <literal>.</literal>, converting the name
+          to uppercase and prepending <literal>MAUTRIX_TELEGRAM_</literal>.
+          For example, the first value above maps to <option>appservice.as_token</option>.
         '';
       };
 
