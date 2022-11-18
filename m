From: "pingiun" <pingiun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 3.5.3 -> 4.0.2
Date: Fri, 18 Nov 2022 18:34:48 +0000
Message-ID: <199869.c1320391531@nixpkgs.nixlore.dev>
In-Reply-To: <199869@nixpkgs.nixlore.dev>
References: <199869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199869#issuecomment-1320391531
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this version of mastodon bugged? I get the following error:
```
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29] ActionView::Template::Error (undefined local variable or method `role_id' for #<User id: 1, email: "pingiun@frog.fashion", created_at: "2022-02-19 14:58:04.176664000 +0000", updated_at: "2022-11-18 15:58:26.350569000 +0000", admin: true, locale: "en", encrypted_otp_secret: nil, encrypted_otp_secret_iv: nil, encrypted_otp_secret_salt: nil, consumed_timestep: nil, otp_required_for_login: false, last_emailed_at: "2022-04-19 10:00:00.339662000 +0000", otp_backup_codes: nil, account_id: 107825245977676788, disabled: false, moderator: false, invite_id: nil, chosen_languages: nil, created_by_application_id: nil, approved: true, sign_in_token: "d9fJHg", sign_in_token_sent_at: "2022-03-28 12:14:08.316039000 +0000", webauthn_id: nil, sign_up_ip: nil, otp_secret: nil>
Nov 18 18:30:31 bigarm puma[4078109]: Did you mean?  role):
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29]      6:
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29]      7:   %meta{ name: 'applicationServerKey', content: Rails.configuration.x.vapid_public_key }
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29]      8:
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29]      9:   = render_initial_state
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29]     10:   = javascript_pack_tag 'application', crossorigin: 'anonymous'
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29]     11:
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29]     12: .notranslate.app-holder#mastodon{ data: { props: Oj.dump(default_props) } }
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29]
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29] app/models/user.rb:157:in `role'
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29] app/models/account.rb:124:in `user_role'
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29] app/presenters/initial_state_presenter.rb:9:in `role'
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29] app/helpers/application_helper.rb:223:in `render_initial_state'
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29] app/views/shared/_web_app.html.haml:9
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29] app/views/shared/_web_app.html.haml:1
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29] app/views/home/index.html.haml:7
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29] app/controllers/concerns/localized.rb:11:in `set_locale'
Nov 18 18:30:31 bigarm puma[4078109]: [fe3b6a6e-4270-4a96-9525-1c69120fba29] lib/mastodon/rack_middleware.rb:9:in `call'
```
