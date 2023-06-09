From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lemmy 0.17.3 crashes with "Couldn't run DB Migrations"
Date: Fri, 09 Jun 2023 19:18:45 +0000
Message-ID: <236890.c1585030861@nixpkgs.nixlore.dev>
In-Reply-To: <236890@nixpkgs.nixlore.dev>
References: <236890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236890#issuecomment-1585030861
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like the problem is coming from https://github.com/LemmyNet/lemmy/blob/main/crates/db_schema/src/utils.rs#L164
reading the description of the function https://docs.rs/diesel_migrations/latest/diesel_migrations/macro.embed_migrations.html
this looks like diesel can't find embedded migrations.
I think the only way this can be fixed is to patch the code to get the path of the embedded migrations from the environment.
@marcusramberg maybe you haven't run into this because you started running with the latest version ?

Is anyone interested in making the fix ? (there could be another way to fix this, I'm open to supporting whatever solution anyone finds).
