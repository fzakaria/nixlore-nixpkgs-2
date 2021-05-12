From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon: 3.3.0 -> 3.4.0
Date: Wed, 12 May 2021 18:07:41 +0000
Message-ID: <122287.c839987473@nixpkgs.nixlore.dev>
In-Reply-To: <122287@nixpkgs.nixlore.dev>
References: <122287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122287#issuecomment-839987473
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking upgrade on test vm from 3.3.0 to 3.4.0rc2 with this script:
```
cat /nix/store/3969334wnxj6bh0b1rbyzf2sfm3siljr-unit-script-mastodon-init-db-start/bin/mastodon-init-db-start
#!/nix/store/68c5b0h2w2ab57sbas1b4m073ik8hlm5-bash-4.4-p23/bin/bash -e
umask 077

PGPASSFILE=/tmp/pgpasswd$$
export PGPASSFILE
cat > $PGPASSFILE <<EOF
192.168.122.1:5432:elven_mastodon:mastodon:$(cat /var/lib/mastodon/private/_passwd_postgresl_mastodon)
EOF

if [ `psql --host 192.168.122.1 --user mastodon elven_mastodon -c \
        "select count(*) from pg_class c \
        join pg_namespace s on s.oid = c.relnamespace \
        where s.nspname not in ('pg_catalog', 'pg_toast', 'information_schema') \
        and s.nspname not like 'pg_temp%';" | sed -n 3p` -eq 0 ]; then
  SAFETY_ASSURED=1 rake db:schema:load
  rake db:seed
else
  rake db:migrate
fi
rm $PGPASSFILE

```
```
mastodon-init-db-start[9096]: Migrating to CreateRules (20210221045109)
mastodon-init-db-start[9096]: == 20210221045109 CreateRules: migrating ======================================
mastodon-init-db-start[9096]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[9096]: -- create_table(:rules, {})
mastodon-init-db-start[9096]:    -> 0.0358s
mastodon-init-db-start[9096]: == 20210221045109 CreateRules: migrated (0.0373s) =============================
mastodon-init-db-start[9096]: Migrating to AccountIdsToTimestampIds (20210306164523)
mastodon-init-db-start[9096]: == 20210306164523 AccountIdsToTimestampIds: migrating =========================
mastodon-init-db-start[9096]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[9096]: -- execute("ALTER TABLE accounts ALTER COLUMN id SET DEFAULT timestamp_id('accounts')")
mastodon-init-db-start[9096]:    -> 0.0154s
mastodon-init-db-start[9096]: == 20210306164523 AccountIdsToTimestampIds: migrated (0.2125s) ================
mastodon-init-db-start[9096]: Migrating to RemoveSubscriptionExpiresAtFromAccounts (20210308133107)
mastodon-init-db-start[9096]: == 20210308133107 RemoveSubscriptionExpiresAtFromAccounts: migrating ==========
mastodon-init-db-start[9096]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[9096]: -- remove_column(:accounts, :subscription_expires_at, :datetime, {:null=>true, :default=>nil})
mastodon-init-db-start[9096]:    -> 0.1603s
mastodon-init-db-start[9096]: == 20210308133107 RemoveSubscriptionExpiresAtFromAccounts: migrated (0.1611s) =
mastodon-init-db-start[9096]: Migrating to CreateAccountSummaries (20210322164601)
mastodon-init-db-start[9096]: == 20210322164601 CreateAccountSummaries: migrating ===========================
mastodon-init-db-start[9096]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[9096]: -- create_view(:account_summaries, {:materialized=>{:no_data=>true}})
mastodon-init-db-start[9096]:    -> 0.1764s
mastodon-init-db-start[9096]: -- add_index(:account_summaries, :account_id, {:unique=>true})
mastodon-init-db-start[9096]:    -> 0.0061s
mastodon-init-db-start[9096]: == 20210322164601 CreateAccountSummaries: migrated (0.1834s) ==================
mastodon-init-db-start[9096]: Migrating to CreateFollowRecommendations (20210323114347)
mastodon-init-db-start[9096]: == 20210323114347 CreateFollowRecommendations: migrating ======================
mastodon-init-db-start[9096]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[9096]: -- create_view(:follow_recommendations)
mastodon-init-db-start[9096]:    -> 0.0662s
mastodon-init-db-start[9096]: == 20210323114347 CreateFollowRecommendations: migrated (0.0700s) =============
mastodon-init-db-start[9096]: Migrating to CreateFollowRecommendationSuppressions (20210324171613)
mastodon-init-db-start[9096]: == 20210324171613 CreateFollowRecommendationSuppressions: migrating ===========
mastodon-init-db-start[9096]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[9096]: -- create_table(:follow_recommendation_suppressions)
mastodon-init-db-start[9096]:    -> 0.0151s
mastodon-init-db-start[9096]: == 20210324171613 CreateFollowRecommendationSuppressions: migrated (0.0158s) ==
mastodon-init-db-start[9096]: Migrating to CreateCanonicalEmailBlocks (20210416200740)
mastodon-init-db-start[9096]: == 20210416200740 CreateCanonicalEmailBlocks: migrating =======================
mastodon-init-db-start[9096]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[9096]: -- create_table(:canonical_email_blocks)
mastodon-init-db-start[9096]:    -> 0.0369s
mastodon-init-db-start[9096]: == 20210416200740 CreateCanonicalEmailBlocks: migrated (0.0376s) ==============
mastodon-init-db-start[9096]: Migrating to AddCaseInsensitiveBtreeIndexToTags (20210421121431)
mastodon-init-db-start[9096]: == 20210421121431 AddCaseInsensitiveBtreeIndexToTags: migrating ===============
mastodon-init-db-start[9096]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[9096]: -- execute("CREATE UNIQUE INDEX CONCURRENTLY index_tags_on_name_lower_btree ON tags (lower(name) text_pattern_ops)")
mastodon-init-db-start[9096]:    -> 0.0031s
mastodon-init-db-start[9096]: -- remove_index(:tags, {:name=>"index_tags_on_name_lower"})
mastodon-init-db-start[9096]:    -> 0.0038s
mastodon-init-db-start[9096]: == 20210421121431 AddCaseInsensitiveBtreeIndexToTags: migrated (0.0076s) ======
mastodon-init-db-start[9096]: Migrating to AddIndexOnMediaAttachmentsAccountIdStatusId (20210425135952)
mastodon-init-db-start[9096]: == 20210425135952 AddIndexOnMediaAttachmentsAccountIdStatusId: migrating ======
mastodon-init-db-start[9096]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[9096]: -- add_index(:media_attachments, [:account_id, :status_id], {:order=>{:status_id=>:desc}, :algorithm=>:concurrently})
mastodon-init-db-start[9096]:    -> 0.0099s
mastodon-init-db-start[9096]: -- remove_index(:media_attachments, :account_id, {:algorithm=>:concurrently})
mastodon-init-db-start[9096]:    -> 0.0129s
mastodon-init-db-start[9096]: == 20210425135952 AddIndexOnMediaAttachmentsAccountIdStatusId: migrated (0.0235s)
mastodon-init-db-start[9096]: Migrating to DropAccountTagStats (20210502233513)
mastodon-init-db-start[9096]: == 20210502233513 DropAccountTagStats: migrating ==============================
mastodon-init-db-start[9096]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[9096]: -- drop_table(:account_tag_stats)
mastodon-init-db-start[9096]:    -> 0.0067s
mastodon-init-db-start[9096]: == 20210502233513 DropAccountTagStats: migrated (0.0073s) =====================
mastodon-init-db-start[9096]: Migrating to UpdateFollowRecommendationsToVersion2 (20210505174616)
mastodon-init-db-start[9096]: == 20210505174616 UpdateFollowRecommendationsToVersion2: migrating ============
mastodon-init-db-start[9096]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[9096]: -- drop_view(:follow_recommendations)
mastodon-init-db-start[9096]:    -> 0.0095s
mastodon-init-db-start[9096]: -- create_view(:follow_recommendations, {:version=>2, :materialized=>{:no_data=>true}})
mastodon-init-db-start[9096]:    -> 0.0081s
mastodon-init-db-start[9096]: -- add_index(:follow_recommendations, :account_id, {:unique=>true})
mastodon-init-db-start[9096]:    -> 0.0030s
mastodon-init-db-start[9096]: == 20210505174616 UpdateFollowRecommendationsToVersion2: migrated (0.0255s) ===
mastodon-init-db-start[9096]: Migrating to RemoveHubURLFromAccounts (20210507001928)
mastodon-init-db-start[9096]: == 20210507001928 RemoveHubURLFromAccounts: migrating =========================
mastodon-init-db-start[9096]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[9096]: -- remove_column(:accounts, :secret, :string, {:null=>false, :default=>""})
mastodon-init-db-start[9096]:    -> 0.0010s
mastodon-init-db-start[9096]: -- remove_column(:accounts, :remote_url, :string, {:null=>false, :default=>""})
mastodon-init-db-start[9096]:    -> 0.0008s
mastodon-init-db-start[9096]: -- remove_column(:accounts, :salmon_url, :string, {:null=>false, :default=>""})
mastodon-init-db-start[9096]:    -> 0.0008s
mastodon-init-db-start[9096]: -- remove_column(:accounts, :hub_url, :string, {:null=>false, :default=>""})
mastodon-init-db-start[9096]:    -> 0.0009s
mastodon-init-db-start[9096]: == 20210507001928 RemoveHubURLFromAccounts: migrated (0.0048s) ================
mastodon-init-db-start[9096]: Your database collation is susceptible to index corruption.
mastodon-init-db-start[9096]:   (This warning does not indicate that index corruption has occurred and can be ignored)
mastodon-init-db-start[9096]:   (To learn more, visit: https://docs.joinmastodon.org/admin/troubleshooting/index-corruption/)

```
@Gargron message `Your database collation is susceptible to index corruption.` сan be ignored? Is the update proceeding correctly?
