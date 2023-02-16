From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12: 12.0.0 -> 12.0.1
Date: Thu, 16 Feb 2023 22:23:28 +0000
Message-ID: <215229.c1433796325@nixpkgs.nixlore.dev>
In-Reply-To: <215229@nixpkgs.nixlore.dev>
References: <215229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215229#issuecomment-1433796325
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python310Packages.scikit-tda` fails due to an unrelated error in the test suite of `python310Packages.kmapper`.
```bash
[connorbaker@fedora Documents]$ nix build nixpkgs/master#python310Packages.scikit-tda --cores 1 -j 1 -L
...
python3.10-kmapper> Executing pytestCheckPhase
python3.10-kmapper> ============================= test session starts ==============================
python3.10-kmapper> platform linux -- Python 3.10.9, pytest-7.2.0, pluggy-1.0.0
python3.10-kmapper> rootdir: /tmp/nix-build-python3.10-kmapper-2.0.1.drv-0/source
python3.10-kmapper> collected 101 items                                                            
python3.10-kmapper> test/test_adapters.py ...                                                [  2%]
python3.10-kmapper> test/test_coverer.py ............F.....                                  [ 20%]
python3.10-kmapper> test/test_drawing.py ..                                                  [ 22%]
python3.10-kmapper> test/test_mapper.py ....................F........F                       [ 52%]
python3.10-kmapper> test/test_nerve.py ......                                                [ 58%]
python3.10-kmapper> test/test_plotly.py ......                                               [ 64%]
python3.10-kmapper> test/test_visuals.py ....................................                [100%]
python3.10-kmapper> =================================== FAILURES ===================================
python3.10-kmapper> __________________________ TestCover.test_radius_dist __________________________
python3.10-kmapper> self = <test.test_coverer.TestCover object at 0x7ffde868ad40>
python3.10-kmapper>     def test_radius_dist(self):
python3.10-kmapper>         test_cases = [
python3.10-kmapper>             {"cubes": 1, "range": [0, 4], "overlap": 0.4, "radius": 10.0 / 3},
python3.10-kmapper>             {"cubes": 1, "range": [0, 4], "overlap": 0.9, "radius": 20.0},
python3.10-kmapper>             {"cubes": 2, "range": [-4, 4], "overlap": 0.5, "radius": 4.0},
python3.10-kmapper>             {"cubes": 3, "range": [-4, 4], "overlap": 0.5, "radius": 2.666666666},
python3.10-kmapper>             {"cubes": 10, "range": [-4, 4], "overlap": 0.5, "radius": 0.8},
python3.10-kmapper>             {"cubes": 10, "range": [-4, 4], "overlap": 1.0, "radius": np.inf},
python3.10-kmapper>         ]
python3.10-kmapper>         for test_case in test_cases:
python3.10-kmapper>             scaler = preprocessing.MinMaxScaler(feature_range=test_case["range"])
python3.10-kmapper> >           data = scaler.fit_transform(np.arange(20).reshape(10, 2))
python3.10-kmapper> test/test_coverer.py:136:
python3.10-kmapper> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/utils/_set_output.py:142: in wrapped
python3.10-kmapper>     data_to_wrap = f(self, X, *args, **kwargs)
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/base.py:859: in fit_transform
python3.10-kmapper>     return self.fit(X, **fit_params).transform(X)
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/preprocessing/_data.py:427: in fit
python3.10-kmapper>     return self.partial_fit(X, y)
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/preprocessing/_data.py:450: in partial_fit
python3.10-kmapper>     self._validate_params()
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/base.py:581: in _validate_params
python3.10-kmapper>     validate_parameter_constraints(
python3.10-kmapper> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-kmapper> parameter_constraints = {'clip': ['boolean'], 'copy': ['boolean'], 'feature_range': [<class 'tuple'>]}
python3.10-kmapper> params = {'clip': False, 'copy': True, 'feature_range': [0, 4]}
python3.10-kmapper> caller_name = 'MinMaxScaler'
python3.10-kmapper>     def validate_parameter_constraints(parameter_constraints, params, caller_name):
python3.10-kmapper>         """Validate types and values of given parameters.
python3.10-kmapper>     
python3.10-kmapper>         Parameters
python3.10-kmapper>         ----------
python3.10-kmapper>         parameter_constraints : dict or {"no_validation"}
python3.10-kmapper>             If "no_validation", validation is skipped for this parameter.
python3.10-kmapper>     
python3.10-kmapper>             If a dict, it must be a dictionary `param_name: list of constraints`.
python3.10-kmapper>             A parameter is valid if it satisfies one of the constraints from the list.
python3.10-kmapper>             Constraints can be:
python3.10-kmapper>             - an Interval object, representing a continuous or discrete range of numbers
python3.10-kmapper>             - the string "array-like"
python3.10-kmapper>             - the string "sparse matrix"
python3.10-kmapper>             - the string "random_state"
python3.10-kmapper>             - callable
python3.10-kmapper>             - None, meaning that None is a valid value for the parameter
python3.10-kmapper>             - any type, meaning that any instance of this type is valid
python3.10-kmapper>             - an Options object, representing a set of elements of a given type
python3.10-kmapper>             - a StrOptions object, representing a set of strings
python3.10-kmapper>             - the string "boolean"
python3.10-kmapper>             - the string "verbose"
python3.10-kmapper>             - the string "cv_object"
python3.10-kmapper>             - the string "missing_values"
python3.10-kmapper>             - a HasMethods object, representing method(s) an object must have
python3.10-kmapper>             - a Hidden object, representing a constraint not meant to be exposed to the user
python3.10-kmapper>     
python3.10-kmapper>         params : dict
python3.10-kmapper>             A dictionary `param_name: param_value`. The parameters to validate against the
python3.10-kmapper>             constraints.
python3.10-kmapper>     
python3.10-kmapper>         caller_name : str
python3.10-kmapper>             The name of the estimator or function or method that called this function.
python3.10-kmapper>         """
python3.10-kmapper>         for param_name, param_val in params.items():
python3.10-kmapper>             # We allow parameters to not have a constraint so that third party estimators
python3.10-kmapper>             # can inherit from sklearn estimators without having to necessarily use the
python3.10-kmapper>             # validation tools.
python3.10-kmapper>             if param_name not in parameter_constraints:
python3.10-kmapper>                 continue
python3.10-kmapper>             constraints = parameter_constraints[param_name]
python3.10-kmapper>             if constraints == "no_validation":
python3.10-kmapper>                 continue
python3.10-kmapper>             constraints = [make_constraint(constraint) for constraint in constraints]
python3.10-kmapper>             for constraint in constraints:
python3.10-kmapper>                 if constraint.is_satisfied_by(param_val):
python3.10-kmapper>                     # this constraint is satisfied, no need to check further.
python3.10-kmapper>                     break
python3.10-kmapper>             else:
python3.10-kmapper>                 # No constraint is satisfied, raise with an informative message.
python3.10-kmapper>                 # Ignore constraints that we don't want to expose in the error message,
python3.10-kmapper>                 # i.e. options that are for internal purpose or not officially supported.
python3.10-kmapper>                 constraints = [
python3.10-kmapper>                     constraint for constraint in constraints if not constraint.hidden
python3.10-kmapper>                 ]
python3.10-kmapper>                 if len(constraints) == 1:
python3.10-kmapper>                     constraints_str = f"{constraints[0]}"
python3.10-kmapper>                 else:
python3.10-kmapper>                     constraints_str = (
python3.10-kmapper>                         f"{', '.join([str(c) for c in constraints[:-1]])} or"
python3.10-kmapper>                         f" {constraints[-1]}"
python3.10-kmapper>                     )
python3.10-kmapper> >               raise InvalidParameterError(
python3.10-kmapper>                     f"The {param_name!r} parameter of {caller_name} must be"
python3.10-kmapper>                     f" {constraints_str}. Got {param_val!r} instead."
python3.10-kmapper>                 )
python3.10-kmapper> E               sklearn.utils._param_validation.InvalidParameterError: The 'feature_range' parameter of MinMaxScaler must be an instance of 'tuple'. Got [0, 4] instead.
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/utils/_param_validation.py:97: InvalidParameterError
python3.10-kmapper> __________________________ TestLens.test_sparse_array __________________________
python3.10-kmapper> self = <test.test_mapper.TestLens object at 0x7ffde841ed10>
python3.10-kmapper>     def test_sparse_array(self):
python3.10-kmapper>         mapper = KeplerMapper()
python3.10-kmapper>         data = sparse.random(100, 10)
python3.10-kmapper> >       lens = mapper.fit_transform(data)
python3.10-kmapper> test/test_mapper.py:282:
python3.10-kmapper> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-kmapper> kmapper/kmapper.py:361: in fit_transform
python3.10-kmapper>     lens = self.project(
python3.10-kmapper> kmapper/kmapper.py:284: in project
python3.10-kmapper>     X = scaler.fit_transform(X)
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/utils/_set_output.py:142: in wrapped
python3.10-kmapper>     data_to_wrap = f(self, X, *args, **kwargs)
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/base.py:859: in fit_transform
python3.10-kmapper>     return self.fit(X, **fit_params).transform(X)
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/preprocessing/_data.py:427: in fit
python3.10-kmapper>     return self.partial_fit(X, y)
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/preprocessing/_data.py:466: in partial_fit
python3.10-kmapper>     X = self._validate_data(
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/base.py:546: in _validate_data
python3.10-kmapper>     X = check_array(X, input_name="X", **check_params)
python3.10-kmapper> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-kmapper> array = matrix([[0.        ],
python3.10-kmapper>         [0.        ],
python3.10-kmapper>         [0.48069749],
python3.10-kmapper>         [0.        ],
python3.10-kmapper>         [0.        ],
python3.10-kmapper>         ...      ],
python3.10-kmapper>         [0.        ],
python3.10-kmapper>         [0.        ],
python3.10-kmapper>         [0.        ],
python3.10-kmapper>         [0.        ],
python3.10-kmapper>         [0.        ]])
python3.10-kmapper> accept_sparse = False
python3.10-kmapper>     def check_array(
python3.10-kmapper>         array,
python3.10-kmapper>         accept_sparse=False,
python3.10-kmapper>         *,
python3.10-kmapper>         accept_large_sparse=True,
python3.10-kmapper>         dtype="numeric",
python3.10-kmapper>         order=None,
python3.10-kmapper>         copy=False,
python3.10-kmapper>         force_all_finite=True,
python3.10-kmapper>         ensure_2d=True,
python3.10-kmapper>         allow_nd=False,
python3.10-kmapper>         ensure_min_samples=1,
python3.10-kmapper>         ensure_min_features=1,
python3.10-kmapper>         estimator=None,
python3.10-kmapper>         input_name="",
python3.10-kmapper>     ):
python3.10-kmapper>         """Input validation on an array, list, sparse matrix or similar.
python3.10-kmapper>     
python3.10-kmapper>         By default, the input is checked to be a non-empty 2D array containing
python3.10-kmapper>         only finite values. If the dtype of the array is object, attempt
python3.10-kmapper>         converting to float, raising on failure.
python3.10-kmapper>     
python3.10-kmapper>         Parameters
python3.10-kmapper>         ----------
python3.10-kmapper>         array : object
python3.10-kmapper>             Input object to check / convert.
python3.10-kmapper>     
python3.10-kmapper>         accept_sparse : str, bool or list/tuple of str, default=False
python3.10-kmapper>             String[s] representing allowed sparse matrix formats, such as 'csc',
python3.10-kmapper>             'csr', etc. If the input is sparse but not in the allowed format,
python3.10-kmapper>             it will be converted to the first listed format. True allows the input
python3.10-kmapper>             to be any format. False means that a sparse matrix input will
python3.10-kmapper>             raise an error.
python3.10-kmapper>     
python3.10-kmapper>         accept_large_sparse : bool, default=True
python3.10-kmapper>             If a CSR, CSC, COO or BSR sparse matrix is supplied and accepted by
python3.10-kmapper>             accept_sparse, accept_large_sparse=False will cause it to be accepted
python3.10-kmapper>             only if its indices are stored with a 32-bit dtype.
python3.10-kmapper>     
python3.10-kmapper>             .. versionadded:: 0.20
python3.10-kmapper>     
python3.10-kmapper>         dtype : 'numeric', type, list of type or None, default='numeric'
python3.10-kmapper>             Data type of result. If None, the dtype of the input is preserved.
python3.10-kmapper>             If "numeric", dtype is preserved unless array.dtype is object.
python3.10-kmapper>             If dtype is a list of types, conversion on the first type is only
python3.10-kmapper>             performed if the dtype of the input is not in the list.
python3.10-kmapper>     
python3.10-kmapper>         order : {'F', 'C'} or None, default=None
python3.10-kmapper>             Whether an array will be forced to be fortran or c-style.
python3.10-kmapper>             When order is None (default), then if copy=False, nothing is ensured
python3.10-kmapper>             about the memory layout of the output array; otherwise (copy=True)
python3.10-kmapper>             the memory layout of the returned array is kept as close as possible
python3.10-kmapper>             to the original array.
python3.10-kmapper>     
python3.10-kmapper>         copy : bool, default=False
python3.10-kmapper>             Whether a forced copy will be triggered. If copy=False, a copy might
python3.10-kmapper>             be triggered by a conversion.
python3.10-kmapper>     
python3.10-kmapper>         force_all_finite : bool or 'allow-nan', default=True
python3.10-kmapper>             Whether to raise an error on np.inf, np.nan, pd.NA in array. The
python3.10-kmapper>             possibilities are:
python3.10-kmapper>     
python3.10-kmapper>             - True: Force all values of array to be finite.
python3.10-kmapper>             - False: accepts np.inf, np.nan, pd.NA in array.
python3.10-kmapper>             - 'allow-nan': accepts only np.nan and pd.NA values in array. Values
python3.10-kmapper>               cannot be infinite.
python3.10-kmapper>     
python3.10-kmapper>             .. versionadded:: 0.20
python3.10-kmapper>                ``force_all_finite`` accepts the string ``'allow-nan'``.
python3.10-kmapper>     
python3.10-kmapper>             .. versionchanged:: 0.23
python3.10-kmapper>                Accepts `pd.NA` and converts it into `np.nan`
python3.10-kmapper>     
python3.10-kmapper>         ensure_2d : bool, default=True
python3.10-kmapper>             Whether to raise a value error if array is not 2D.
python3.10-kmapper>     
python3.10-kmapper>         allow_nd : bool, default=False
python3.10-kmapper>             Whether to allow array.ndim > 2.
python3.10-kmapper>     
python3.10-kmapper>         ensure_min_samples : int, default=1
python3.10-kmapper>             Make sure that the array has a minimum number of samples in its first
python3.10-kmapper>             axis (rows for a 2D array). Setting to 0 disables this check.
python3.10-kmapper>     
python3.10-kmapper>         ensure_min_features : int, default=1
python3.10-kmapper>             Make sure that the 2D array has some minimum number of features
python3.10-kmapper>             (columns). The default value of 1 rejects empty datasets.
python3.10-kmapper>             This check is only enforced when the input data has effectively 2
python3.10-kmapper>             dimensions or is originally 1D and ``ensure_2d`` is True. Setting to 0
python3.10-kmapper>             disables this check.
python3.10-kmapper>     
python3.10-kmapper>         estimator : str or estimator instance, default=None
python3.10-kmapper>             If passed, include the name of the estimator in warning messages.
python3.10-kmapper>     
python3.10-kmapper>         input_name : str, default=""
python3.10-kmapper>             The data name used to construct the error message. In particular
python3.10-kmapper>             if `input_name` is "X" and the data has NaN values and
python3.10-kmapper>             allow_nan is False, the error message will link to the imputer
python3.10-kmapper>             documentation.
python3.10-kmapper>     
python3.10-kmapper>             .. versionadded:: 1.1.0
python3.10-kmapper>     
python3.10-kmapper>         Returns
python3.10-kmapper>         -------
python3.10-kmapper>         array_converted : object
python3.10-kmapper>             The converted and validated array.
python3.10-kmapper>         """
python3.10-kmapper>         if isinstance(array, np.matrix):
python3.10-kmapper> >           raise TypeError(
python3.10-kmapper>                 "np.matrix is not supported. Please convert to a numpy array with "
python3.10-kmapper>                 "np.asarray. For more information see: "
python3.10-kmapper>                 "https://numpy.org/doc/stable/reference/generated/numpy.matrix.html"
python3.10-kmapper>             )
python3.10-kmapper> E           TypeError: np.matrix is not supported. Please convert to a numpy array with np.asarray. For more information see: https://numpy.org/doc/stable/reference/generated/numpy.matrix.html
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/utils/validation.py:737: TypeError
python3.10-kmapper> ___________________________ TestLens.test_map_sparse ___________________________
python3.10-kmapper> self = <test.test_mapper.TestLens object at 0x7ffde841d960>
python3.10-kmapper>     def test_map_sparse(self):
python3.10-kmapper>         mapper = KeplerMapper()
python3.10-kmapper>         data = sparse.random(100, 10, random_state=100101)
python3.10-kmapper> >       lens = mapper.fit_transform(data)
python3.10-kmapper> test/test_mapper.py:432:
python3.10-kmapper> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-kmapper> kmapper/kmapper.py:361: in fit_transform
python3.10-kmapper>     lens = self.project(
python3.10-kmapper> kmapper/kmapper.py:284: in project
python3.10-kmapper>     X = scaler.fit_transform(X)
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/utils/_set_output.py:142: in wrapped
python3.10-kmapper>     data_to_wrap = f(self, X, *args, **kwargs)
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/base.py:859: in fit_transform
python3.10-kmapper>     return self.fit(X, **fit_params).transform(X)
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/preprocessing/_data.py:427: in fit
python3.10-kmapper>     return self.partial_fit(X, y)
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/preprocessing/_data.py:466: in partial_fit
python3.10-kmapper>     X = self._validate_data(
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/base.py:546: in _validate_data
python3.10-kmapper>     X = check_array(X, input_name="X", **check_params)
python3.10-kmapper> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-kmapper> array = matrix([[0.9563001 ],
python3.10-kmapper>         [0.54787935],
python3.10-kmapper>         [0.        ],
python3.10-kmapper>         [0.        ],
python3.10-kmapper>         [0.        ],
python3.10-kmapper>         ...      ],
python3.10-kmapper>         [0.        ],
python3.10-kmapper>         [0.88231185],
python3.10-kmapper>         [0.        ],
python3.10-kmapper>         [0.63616756],
python3.10-kmapper>         [0.2823345 ]])
python3.10-kmapper> accept_sparse = False
python3.10-kmapper>     def check_array(
python3.10-kmapper>         array,
python3.10-kmapper>         accept_sparse=False,
python3.10-kmapper>         *,
python3.10-kmapper>         accept_large_sparse=True,
python3.10-kmapper>         dtype="numeric",
python3.10-kmapper>         order=None,
python3.10-kmapper>         copy=False,
python3.10-kmapper>         force_all_finite=True,
python3.10-kmapper>         ensure_2d=True,
python3.10-kmapper>         allow_nd=False,
python3.10-kmapper>         ensure_min_samples=1,
python3.10-kmapper>         ensure_min_features=1,
python3.10-kmapper>         estimator=None,
python3.10-kmapper>         input_name="",
python3.10-kmapper>     ):
python3.10-kmapper>         """Input validation on an array, list, sparse matrix or similar.
python3.10-kmapper>     
python3.10-kmapper>         By default, the input is checked to be a non-empty 2D array containing
python3.10-kmapper>         only finite values. If the dtype of the array is object, attempt
python3.10-kmapper>         converting to float, raising on failure.
python3.10-kmapper>     
python3.10-kmapper>         Parameters
python3.10-kmapper>         ----------
python3.10-kmapper>         array : object
python3.10-kmapper>             Input object to check / convert.
python3.10-kmapper>     
python3.10-kmapper>         accept_sparse : str, bool or list/tuple of str, default=False
python3.10-kmapper>             String[s] representing allowed sparse matrix formats, such as 'csc',
python3.10-kmapper>             'csr', etc. If the input is sparse but not in the allowed format,
python3.10-kmapper>             it will be converted to the first listed format. True allows the input
python3.10-kmapper>             to be any format. False means that a sparse matrix input will
python3.10-kmapper>             raise an error.
python3.10-kmapper>     
python3.10-kmapper>         accept_large_sparse : bool, default=True
python3.10-kmapper>             If a CSR, CSC, COO or BSR sparse matrix is supplied and accepted by
python3.10-kmapper>             accept_sparse, accept_large_sparse=False will cause it to be accepted
python3.10-kmapper>             only if its indices are stored with a 32-bit dtype.
python3.10-kmapper>     
python3.10-kmapper>             .. versionadded:: 0.20
python3.10-kmapper>     
python3.10-kmapper>         dtype : 'numeric', type, list of type or None, default='numeric'
python3.10-kmapper>             Data type of result. If None, the dtype of the input is preserved.
python3.10-kmapper>             If "numeric", dtype is preserved unless array.dtype is object.
python3.10-kmapper>             If dtype is a list of types, conversion on the first type is only
python3.10-kmapper>             performed if the dtype of the input is not in the list.
python3.10-kmapper>     
python3.10-kmapper>         order : {'F', 'C'} or None, default=None
python3.10-kmapper>             Whether an array will be forced to be fortran or c-style.
python3.10-kmapper>             When order is None (default), then if copy=False, nothing is ensured
python3.10-kmapper>             about the memory layout of the output array; otherwise (copy=True)
python3.10-kmapper>             the memory layout of the returned array is kept as close as possible
python3.10-kmapper>             to the original array.
python3.10-kmapper>     
python3.10-kmapper>         copy : bool, default=False
python3.10-kmapper>             Whether a forced copy will be triggered. If copy=False, a copy might
python3.10-kmapper>             be triggered by a conversion.
python3.10-kmapper>     
python3.10-kmapper>         force_all_finite : bool or 'allow-nan', default=True
python3.10-kmapper>             Whether to raise an error on np.inf, np.nan, pd.NA in array. The
python3.10-kmapper>             possibilities are:
python3.10-kmapper>     
python3.10-kmapper>             - True: Force all values of array to be finite.
python3.10-kmapper>             - False: accepts np.inf, np.nan, pd.NA in array.
python3.10-kmapper>             - 'allow-nan': accepts only np.nan and pd.NA values in array. Values
python3.10-kmapper>               cannot be infinite.
python3.10-kmapper>     
python3.10-kmapper>             .. versionadded:: 0.20
python3.10-kmapper>                ``force_all_finite`` accepts the string ``'allow-nan'``.
python3.10-kmapper>     
python3.10-kmapper>             .. versionchanged:: 0.23
python3.10-kmapper>                Accepts `pd.NA` and converts it into `np.nan`
python3.10-kmapper>     
python3.10-kmapper>         ensure_2d : bool, default=True
python3.10-kmapper>             Whether to raise a value error if array is not 2D.
python3.10-kmapper>     
python3.10-kmapper>         allow_nd : bool, default=False
python3.10-kmapper>             Whether to allow array.ndim > 2.
python3.10-kmapper>     
python3.10-kmapper>         ensure_min_samples : int, default=1
python3.10-kmapper>             Make sure that the array has a minimum number of samples in its first
python3.10-kmapper>             axis (rows for a 2D array). Setting to 0 disables this check.
python3.10-kmapper>     
python3.10-kmapper>         ensure_min_features : int, default=1
python3.10-kmapper>             Make sure that the 2D array has some minimum number of features
python3.10-kmapper>             (columns). The default value of 1 rejects empty datasets.
python3.10-kmapper>             This check is only enforced when the input data has effectively 2
python3.10-kmapper>             dimensions or is originally 1D and ``ensure_2d`` is True. Setting to 0
python3.10-kmapper>             disables this check.
python3.10-kmapper>     
python3.10-kmapper>         estimator : str or estimator instance, default=None
python3.10-kmapper>             If passed, include the name of the estimator in warning messages.
python3.10-kmapper>     
python3.10-kmapper>         input_name : str, default=""
python3.10-kmapper>             The data name used to construct the error message. In particular
python3.10-kmapper>             if `input_name` is "X" and the data has NaN values and
python3.10-kmapper>             allow_nan is False, the error message will link to the imputer
python3.10-kmapper>             documentation.
python3.10-kmapper>     
python3.10-kmapper>             .. versionadded:: 1.1.0
python3.10-kmapper>     
python3.10-kmapper>         Returns
python3.10-kmapper>         -------
python3.10-kmapper>         array_converted : object
python3.10-kmapper>             The converted and validated array.
python3.10-kmapper>         """
python3.10-kmapper>         if isinstance(array, np.matrix):
python3.10-kmapper> >           raise TypeError(
python3.10-kmapper>                 "np.matrix is not supported. Please convert to a numpy array with "
python3.10-kmapper>                 "np.asarray. For more information see: "
python3.10-kmapper>                 "https://numpy.org/doc/stable/reference/generated/numpy.matrix.html"
python3.10-kmapper>             )
python3.10-kmapper> E           TypeError: np.matrix is not supported. Please convert to a numpy array with np.asarray. For more information see: https://numpy.org/doc/stable/reference/generated/numpy.matrix.html
python3.10-kmapper> /nix/store/avaqkdjpx2w50dgyq9769fa3ghvr8cvx-python3.10-scikit-learn-1.2.1/lib/python3.10/site-packages/sklearn/utils/validation.py:737: TypeError
python3.10-kmapper> =============================== warnings summary ===============================
python3.10-kmapper> ../../../nix/store/sbvvsq13chaw7hpqll69wv69jz11rbzg-python3.10-jupyter_client-7.4.8/lib/python3.10/site-packages/jupyter_client/connect.py:27
python3.10-kmapper>   /nix/store/sbvvsq13chaw7hpqll69wv69jz11rbzg-python3.10-jupyter_client-7.4.8/lib/python3.10/site-packages/jupyter_client/connect.py:27: DeprecationWarning: Jupyter is migrating its paths to use standard platformdirs
python3.10-kmapper>   given by the platformdirs library.  To remove this warning and
python3.10-kmapper>   see the appropriate new directories, set the environment variable
python3.10-kmapper>   `JUPYTER_PLATFORM_DIRS=1` and then run `jupyter --paths`.
python3.10-kmapper>   The use of platformdirs will be the default in `jupyter_core` v6
python3.10-kmapper>     from jupyter_core.paths import jupyter_data_dir
python3.10-kmapper> test/test_coverer.py::TestCoverBasic::test_find_1d[Cover]
python3.10-kmapper> test/test_coverer.py::TestCoverBasic::test_find_2d[Cover]
python3.10-kmapper> test/test_coverer.py::TestCoverBounds::test_bounds
python3.10-kmapper>   /tmp/nix-build-python3.10-kmapper-2.0.1.drv-0/source/kmapper/cover.py:111: DeprecationWarning: `np.float` is a deprecated alias for the builtin `float`. To silence this warning, use `float` by itself. Doing this will not modify any behavior and is safe. If you specifically wanted the numpy scalar type, use `np.float64` here.
python3.10-kmapper>   Deprecated in NumPy 1.20; for more details and guidance: https://numpy.org/devdocs/release/1.20.0-notes.html#deprecations
python3.10-kmapper>     limits_array[self.limits != np.float("inf")] = 0
python3.10-kmapper> test/test_coverer.py::TestCoverBasic::test_find_1d[Cover]
python3.10-kmapper> test/test_coverer.py::TestCoverBasic::test_find_2d[Cover]
python3.10-kmapper> test/test_coverer.py::TestCoverBounds::test_bounds
python3.10-kmapper>   /tmp/nix-build-python3.10-kmapper-2.0.1.drv-0/source/kmapper/cover.py:112: DeprecationWarning: `np.float` is a deprecated alias for the builtin `float`. To silence this warning, use `float` by itself. Doing this will not modify any behavior and is safe. If you specifically wanted the numpy scalar type, use `np.float64` here.
python3.10-kmapper>   Deprecated in NumPy 1.20; for more details and guidance: https://numpy.org/devdocs/release/1.20.0-notes.html#deprecations
python3.10-kmapper>     self.limits[self.limits == np.float("inf")] = 0
python3.10-kmapper> test/test_coverer.py::TestCoverBounds::test_bounds
python3.10-kmapper> test/test_coverer.py::TestCoverBounds::test_bounds
python3.10-kmapper>   /tmp/nix-build-python3.10-kmapper-2.0.1.drv-0/source/test/test_coverer.py:222: DeprecationWarning: `np.float` is a deprecated alias for the builtin `float`. To silence this warning, use `float` by itself. Doing this will not modify any behavior and is safe. If you specifically wanted the numpy scalar type, use `np.float64` here.
python3.10-kmapper>   Deprecated in NumPy 1.20; for more details and guidance: https://numpy.org/devdocs/release/1.20.0-notes.html#deprecations
python3.10-kmapper>     limits = np.array([[np.float("inf"), np.float("inf")], [-10, 100]])
python3.10-kmapper> test/test_mapper.py::TestMap::test_remove_duplicates_argument
python3.10-kmapper>   /tmp/nix-build-python3.10-kmapper-2.0.1.drv-0/source/kmapper/cover.py:191: RuntimeWarning: divide by zero encountered in divide
python3.10-kmapper>     radius = ranges / (2 * (n_cubes) * (1 - perc_overlap))
python3.10-kmapper> test/test_plotly.py::test_plotly_graph
python3.10-kmapper>   /tmp/nix-build-python3.10-kmapper-2.0.1.drv-0/source/kmapper/plotlyviz.py:393: DeprecationWarning: `np.int` is a deprecated alias for the builtin `int`. To silence this warning, use `int` by itself. Doing this will not modify any behavior and is safe. When replacing `np.int`, you may wish to use e.g. `np.int64` or `np.int32` to specify the precision. If you wish to review your current use, check the release note link for additional information.
python3.10-kmapper>   Deprecated in NumPy 1.20; for more details and guidance: https://numpy.org/devdocs/release/1.20.0-notes.html#deprecations
python3.10-kmapper>     [factor_size * node["size"] for node in kmgraph["nodes"]], dtype=np.int
python3.10-kmapper> test/test_visuals.py::TestVisualHelpers::test_visualize_graph_with_cluster_stats_above_below
python3.10-kmapper> test/test_visuals.py::TestVisualHelpers::test_visualize_graph_with_cluster_stats_above_below
python3.10-kmapper> test/test_visuals.py::TestVisualHelpers::test_cluster_stats_above
python3.10-kmapper> test/test_visuals.py::TestVisualHelpers::test_cluster_stats_below
python3.10-kmapper> test/test_visuals.py::TestVisualHelpers::test_cluster_stats_with_no_names
python3.10-kmapper>   /tmp/nix-build-python3.10-kmapper-2.0.1.drv-0/source/kmapper/visuals.py:413: RuntimeWarning:
python3.10-kmapper>   invalid value encountered in divide
python3.10-kmapper> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
python3.10-kmapper> =========================== short test summary info ============================
python3.10-kmapper> FAILED test/test_coverer.py::TestCover::test_radius_dist - sklearn.utils._param_validation.InvalidParameterError: The 'feature_range' ...
python3.10-kmapper> FAILED test/test_mapper.py::TestLens::test_sparse_array - TypeError: np.matrix is not supported. Please convert to a numpy array with...
python3.10-kmapper> FAILED test/test_mapper.py::TestLens::test_map_sparse - TypeError: np.matrix is not supported. Please convert to a numpy array with...
python3.10-kmapper> ================== 3 failed, 98 passed, 16 warnings in 13.71s ==================
python3.10-kmapper> /nix/store/b09v23lirgvci3wzszh22mbkdfj0h0yq-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/g56gsx5di6zbpllr1p883k81g4sv70yl-python3.10-kmapper-2.0.1.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/gpm5vzvi8f5rnlwawr785a58l59phzyl-python3.10-scikit-tda-1.0.0.drv' failed to build
```
