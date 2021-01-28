From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra Maintenance: Complete. Please report issues here.
Date: Thu, 28 Jan 2021 16:16:04 +0000
Message-ID: <111017.c769197072@nixpkgs.nixlore.dev>
In-Reply-To: <111017@nixpkgs.nixlore.dev>
References: <111017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111017#issuecomment-769197072
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, the first migration finished.

```
Jan 28 17:15:10 ceres hydra-init[8327]: upgrading Hydra schema from version 69 to 70
Jan 28 17:15:10 ceres hydra-init[8327]: executing SQL statement: ALTER TABLE JobsetEvals
Jan 28 17:15:10 ceres hydra-init[8327]:     ADD COLUMN errorMsg text,
Jan 28 17:15:10 ceres hydra-init[8327]:     ADD COLUMN errorTime integer NULL
Jan 28 17:15:10 ceres hydra-init[8327]: executing SQL statement: UPDATE jobsetevals
Jan 28 17:15:10 ceres hydra-init[8327]:     SET errorMsg = j.errorMsg,
Jan 28 17:15:10 ceres hydra-init[8327]:         errorTime = j.errorTime
Jan 28 17:15:10 ceres hydra-init[8327]:   FROM (
Jan 28 17:15:10 ceres hydra-init[8327]:     SELECT
Jan 28 17:15:10 ceres hydra-init[8327]:         jobsets.errorMsg,
Jan 28 17:15:10 ceres hydra-init[8327]:         jobsets.errorTime,
Jan 28 17:15:10 ceres hydra-init[8327]:         jobsets.id AS jobset_id,
Jan 28 17:15:10 ceres hydra-init[8327]:         latesteval.id AS eval_id
Jan 28 17:15:10 ceres hydra-init[8327]:     FROM jobsets
Jan 28 17:15:10 ceres hydra-init[8327]:     LEFT JOIN
Jan 28 17:15:10 ceres hydra-init[8327]:         (
Jan 28 17:15:10 ceres hydra-init[8327]:             SELECT
Jan 28 17:15:10 ceres hydra-init[8327]:                 MAX(id) AS id,
Jan 28 17:15:10 ceres hydra-init[8327]:                 project,
Jan 28 17:15:10 ceres hydra-init[8327]:                 jobset
Jan 28 17:15:10 ceres hydra-init[8327]:             FROM jobsetevals
Jan 28 17:15:10 ceres hydra-init[8327]:             GROUP BY project, jobset
Jan 28 17:15:10 ceres hydra-init[8327]:             ORDER BY project, jobset
Jan 28 17:15:10 ceres hydra-init[8327]:         )
Jan 28 17:15:10 ceres hydra-init[8327]:         AS latesteval
Jan 28 17:15:10 ceres hydra-init[8327]:         ON
Jan 28 17:15:10 ceres hydra-init[8327]:             jobsets.name = latesteval.jobset
Jan 28 17:15:10 ceres hydra-init[8327]:             AND jobsets.project = latesteval.project
Jan 28 17:15:10 ceres hydra-init[8327]:     WHERE latesteval.id IS NOT NULL
Jan 28 17:15:10 ceres hydra-init[8327]:     ORDER BY jobsets.id
Jan 28 17:15:10 ceres hydra-init[8327]: )
Jan 28 17:15:10 ceres hydra-init[8327]: AS j
Jan 28 17:15:10 ceres hydra-init[8327]: WHERE id = j.eval_id
Jan 28 17:15:10 ceres hydra-init[8327]: upgrading Hydra schema from version 70 to 71
Jan 28 17:15:10 ceres hydra-init[8327]: executing SQL statement: ALTER TABLE JobsetEvals
Jan 28 17:15:10 ceres hydra-init[8327]:     ADD COLUMN nixExprInput text,
Jan 28 17:15:10 ceres hydra-init[8327]:     ADD COLUMN nixExprPath text
Jan 28 17:15:10 ceres hydra-init[8327]: executing SQL statement: UPDATE jobsetevals
Jan 28 17:15:10 ceres hydra-init[8327]: SET (nixexprinput, nixexprpath) = (
Jan 28 17:15:10 ceres hydra-init[8327]:     SELECT builds.nixexprinput, builds.nixexprpath
Jan 28 17:15:10 ceres hydra-init[8327]:     FROM builds
Jan 28 17:15:10 ceres hydra-init[8327]:     LEFT JOIN jobsetevalmembers
Jan 28 17:15:10 ceres hydra-init[8327]:       ON jobsetevalmembers.build = builds.id
Jan 28 17:15:10 ceres hydra-init[8327]:     WHERE jobsetevalmembers.eval = jobsetevals.id
Jan 28 17:15:10 ceres hydra-init[8327]:     LIMIT 1
Jan 28 17:15:10 ceres hydra-init[8327]: )
Jan 28 17:15:10 ceres hydra-init[8327]: WHERE jobsetevals.id in (
Jan 28 17:15:10 ceres hydra-init[8327]:   SELECT jobsetevalsprime.id
Jan 28 17:15:10 ceres hydra-init[8327]:   FROM jobsetevals as jobsetevalsprime
Jan 28 17:15:10 ceres hydra-init[8327]:   WHERE jobsetevalsprime.nixexprinput IS NULL
Jan 28 17:15:10 ceres hydra-init[8327]:   
Jan 28 17:15:10 ceres hydra-init[8327]:   ORDER BY jobsetevalsprime.id ASC
Jan 28 17:15:10 ceres hydra-init[8327]:   
Jan 28 17:15:10 ceres hydra-init[8327]: )
```
