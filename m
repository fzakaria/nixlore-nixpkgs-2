From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra Maintenance: Complete. Please report issues here.
Date: Thu, 28 Jan 2021 16:17:37 +0000
Message-ID: <111017.c769198118@nixpkgs.nixlore.dev>
In-Reply-To: <111017@nixpkgs.nixlore.dev>
References: <111017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111017#issuecomment-769198118
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Jan 28 17:16:48 ceres hydra-init[8327]: upgrading Hydra schema from version 71 to 72
Jan 28 17:16:48 ceres hydra-init[8327]: executing SQL statement: ALTER TABLE JobsetEvals
Jan 28 17:16:48 ceres hydra-init[8327]:   ADD COLUMN jobset_id integer NULL,
Jan 28 17:16:48 ceres hydra-init[8327]:   ADD FOREIGN KEY (jobset_id)
Jan 28 17:16:48 ceres hydra-init[8327]:       REFERENCES Jobsets(id)
Jan 28 17:16:48 ceres hydra-init[8327]:       ON DELETE CASCADE
Jan 28 17:16:48 ceres hydra-init[8327]: executing SQL statement: UPDATE JobsetEvals
Jan 28 17:16:48 ceres hydra-init[8327]:   SET jobset_id = (
Jan 28 17:16:48 ceres hydra-init[8327]:     SELECT jobsets.id
Jan 28 17:16:48 ceres hydra-init[8327]:     FROM jobsets
Jan 28 17:16:48 ceres hydra-init[8327]:     WHERE jobsets.name = JobsetEvals.jobset
Jan 28 17:16:48 ceres hydra-init[8327]:       AND jobsets.project = JobsetEvals.project
Jan 28 17:16:48 ceres hydra-init[8327]:   )
Jan 28 17:17:13 ceres hydra-init[8327]: executing SQL statement: ALTER TABLE JobsetEvals
Jan 28 17:17:13 ceres hydra-init[8327]:   ALTER COLUMN jobset_id SET NOT NULL,
Jan 28 17:17:13 ceres hydra-init[8327]:   DROP COLUMN jobset,
Jan 28 17:17:13 ceres hydra-init[8327]:   DROP COLUMN project
Jan 28 17:17:14 ceres hydra-init[8327]: executing SQL statement: create index IndexJobsetIdEvals on JobsetEvals(jobset_id) where hasNewBuilds = 1
Jan 28 17:17:14 ceres systemd[1]: Finished hydra-init.service.
```
