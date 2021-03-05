From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Remove google_default_client_{id,secret}
Date: Fri, 05 Mar 2021 12:08:03 +0000
Message-ID: <114977.c791379028@nixpkgs.nixlore.dev>
In-Reply-To: <114977@nixpkgs.nixlore.dev>
References: <114977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114977#issuecomment-791379028
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't have time to test this much but it should work as expected and it might be safer to merge this now: "If this question refers to a chromium derivative, if you set a client_id and secret, you'll have to make sure that the Google signin code is disabled, e.g., by passing the flag --allow-browser-signin=false as the signin integration does not fail gracefully once the quota on the API is exceeded." (but I didn't find any clear statement on this and there's e.g. also: "The chromium code should fail gracefully if a given API is missing from the key, or if the API runs out of quota.").

So let's go ahead and give it a try. It's bound to happen anyway...
